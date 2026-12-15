Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354904;
	b=Gp8JLW0IlD38jj1+nVmgmMgYZzxK0Hg3qYlqcLJXfm63Z4KJ8wiPAfXEWi3vn2On0KRD
	 In/hoRooz73cOqWtW4oSmX9ZJ4X4xk2d9wgPMOSMbuRlpBZlZQsUCiBgX6U6vQP15XXXy
	 qV6eGwXaB7wr1XZlbvYG1OSU0zNrgMr3rqnYSZ9TGMtwTAWmikwJFxaX9fSFIP+5tOV1f
	 2ScyF+NlzsvCH2+S/zpwhmQTVrOQik22Ami2zsPIitsRaWxPqWWxC1cDq5MiuGJEUWOlW
	 BHdRlfaW3AERnIdjQOQIuOrtlvO5Qc0LN0m9yc6MmaV75K8iVWAEiaJLP1cKtKWz4hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354904;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aEf0OKzsbDNCncoDBltqq6CpVVvVqXdCGG1AnYnZW4c=;
	b=vsnjm1N5+FZoUYHYFr1I/qBgibG7bEeUeW1zbxZoJXixBQWrydc6thqRvmJ3b9BGa59+
	 Y0fA5YWQpxfdyZKlvc9oW3K3Ah5RU6BEG5/PnRww01aYqPeZbij8oZ6FzPgRF8vSVFqLq
	 BtRxEJUAZMWf+oV9LEmXprRWW0PPCZM1ta4gXLQ+jDo/YttgAqLiJSzUkoDAm9Iz86f/n
	 eEvph4ULf0SRrAvpw/Mbfd7gepAWFAmgG110FV6Z1JcYW5hL01cO/38vszC9mjUcgrR4+
	 /GLQKcjk9OP7ixmd6RwSmE2dvgdRprBvgSuqj2tDadFmGLf9RWYGlfRYUd8uooQIOcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AdkH1ItG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CMrE5F7+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D793A606A334
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D793A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AdkH1ItG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CMrE5F7+
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwK5n1406962
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aEf0OKzsbDNCncoDBltqq6CpVVvVqXdCGG1AnYnZW4c=; b=AdkH1ItG1Ro2ydNe
	evSHafZeDB4J1zMwB8rkEnvflzMumMfTZDUJkV6KrDiBshmshUseQk+R+L1wfIA1
	YL/fBEOnyOLQobebRkq/w9n/nldrPr//3eokq8hSQ6dCQfX5Po61cwrdU+qntXbA
	XIn/tZYigX5530kfeTymWCUD1QrPs7tKUTF9c1yX3U83e1ncCPgr/BKL/proA77m
	cfmvaJdJXcNfgAXXWPMlxmvOVjjLavNK5mNhxtmTZRzAIBhxS0xFxan49xgtJ4BV
	uIS5WotF9HWUuelg8LLpvRjDFWbRTCnl1j3uTaNkgEUBC3aEYLLuhZSR83Xck7WB
	Lxzu8w==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0b1r9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:03 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc3a482af7so627334137.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354902; x=1797959702; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aEf0OKzsbDNCncoDBltqq6CpVVvVqXdCGG1AnYnZW4c=;
        b=CMrE5F7+kLt5f3KtDeIGpfOrrb+8313rn08NlwbqDbJ734B66fAhjprOIV8ShAVj5y
         gMkQzVt7NJeJV6pgehwwXAEgEe1ixPgR4SUYYQGlaVA1OmIElNJlTYLtrrvYxU8J7A94
         BzAK9yzH62Y/70fRVWGKiwRBOsNV5wwkZPfOvfatIXMMb6f6iVVb6jArwYcu2PpZfQa5
         1Mp/oUmjf+c0HBSX+jS/gkVIw3mKrg1yvy2A7eZB/3kyFwMFavxggFLqmwfEj3qHo/7U
         9alo5mc5eIv5evMq739+66w0MYJlz2/k5y9MklahNG+H0DXwpq2Dw3tOwKPsiFR97Q2G
         bhqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354902; x=1797959702;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aEf0OKzsbDNCncoDBltqq6CpVVvVqXdCGG1AnYnZW4c=;
        b=TYbLwB+9iNglj+WXD1WYvFpWgk3GPybTuqnfm9FzTg0+5roM+4bwbd2v3wptNSWA9R
         1bUqtv/gkBdVACaGKDzx756+1nADEn/L0jtiNNaSrCfzN7A6LLDfoWD0artO2M8GozB2
         fuXR5Jtg0ku0d5n9nCWBnJG8yFEZqs5uY7OKvI6ORwr3HeHIIuH//MmcPzLOjJy2Z8Ij
         k/Ce/qGu8CwU+iRgRLLFitSDEkugwIv5x/3cl6aU/mA2yO3xRr2U3SMg3bPMAJY0f7vf
         YHSsO8QWZg7brzV1dNrtGrx7QS9kYhQDHPTEY/aIRHub7w8ZvMZEwsk9zJRfCB91WbN2
         zxXw==
X-Forwarded-Encrypted: i=1; AL+hErFKflnlyxqydaDR46cQAh+kTtW1IvSTEzfbpsE2gk+X4DvCBVjiOhLCoPS/KAOpvm2nYpgAaRVhrEP+@vger.kernel.org
X-Gm-Message-State: AB4q+uEKC3AMwjcC3r1unngpbRKlvRe4PVi0OE3IfzeWzeHkyfV+2gMN
	GyYeiKwa1LYJ88zKBDE3dBRSqvb8xyx0LmouFrw7MoY5LNo9eIIZJPes3Oev5/wysteeGU/7WO5
	5C1+j3cF60R40/NjqtnCyMe2xvWmLUvCBW1bJdGHEzSt8YhFc5ksUdUVET0wAA8OO
X-Gm-Gg: AZFdTZcMHj7fz/ttndcztnZIphuiFW0mehXlAoHRwURz6aHKXA/1v1XLM/75T1dugWa
	56q6AkPm/OYZaHW4qF1J1vMntINHf9DUplApl2BS3bcgadqURUoL/R1hwGJvUg5SQp0Mnx2MWHX
	Pn82zp5Dzzxwe0RwCsUWARS16i66WQrzklDSDn+m79CtzxuQAmkDWFO5gCw/tVO4wMft6MVfFzk
	+P76Fmf2j8d04Jboh7QAHehd0jpFSL1aibPCeVyrCrtlmKa3S1pjiiLuCfEtyGhd2LfzOqWU+s0
	BX70xuDpBCXDchKtF6l151uMmInUNSsashYsA1XMyheHUI5LxtNPKSJRAKSsUY1WvPsReRFjjCA
	u+1VuKL03aZq38k+qIPxPstQPEYJGCyRUkqOAeQJdS2nC6SXBEu0wHAy+IUyT6XLRqJo1VWa+qY
	CcJkLq2LPf5BaPuPV+5qwM9Oodc79iZ6m5eqN+kLL/MRQkAvYeLmBfI9TQwewvJ4pj6Ih3bvRD
X-Received: by 2002:a05:6102:32d2:b0:7db:b809:81fc with SMTP id ada2fe7eead31-7dbd026d0acmr89792137.32.1797354901990;
        Tue, 15 Dec 2026 09:15:01 -0800 (PST)
X-Received: by 2002:a05:6102:32d2:b0:7db:b809:81fc with SMTP id ada2fe7eead31-7dbd026d0acmr89758137.32.1797354901607;
        Tue, 15 Dec 2026 09:15:01 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.14.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:00 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:43 +0200
Subject: [PATCH v2 05/14] phy: qcom-ipq806x-usb: fix the PHY_PARAM_CTRL1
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
Message-Id: <20261215-msm8974-usb3-v2-5-355309fd8af2@oss.qualcomm.com>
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
        devicetree@vger.kernel.org,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3748;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wAXlpGxTsdLJjafYhYuNbVjlVVvZM5CPDqBbpmjG8RM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWFFH7qJw9Y3vU6Eqg4KuaKVq862h9RdtEhS
 R1FrT4D63SJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1hQAKCRCLPIo+Aiko
 1a8iB/4v6+ABpvq2JBogSwN65cme/JwwBCqpESDWcFlmg9cCd6DT1mf19wK9NKsaeUvrusnu8Qi
 QsdNpwPfu1vRSfFAePFuD80aOZTspiuI74lFUVLny8nepBQb/MUPSgLoaiMG8EMlL96bV/Qika7
 iQ/sCQG6YwG3HdCD63/OusB3IebjKmifNip67xVkQXyB55mpPLUEpM9P9j8j4pDONL1jgL82C/C
 D6lB/rfadAr4OLkfO6ZHeioqSBeV3Upa/OU/otd8ZQyIK2WDD9cHzNdcvoGURIq3RleHstdGvWJ
 J69QbkrVZOrBe3r+A8JbP0iXpKqGwUgYLvrJDUjS2ZUMT6WS
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX8kk7B3IagMdr
 e5zOwTdF7s4FEdpURcXc754oj6F9KxQEv1aacXdyBhDGQusxwgwTF48H7aINh5T1emDzQOo5e29
 ZhdxLNS0zgDHpQEcyN19OLH9WZDBdbOwz8/gsfDi5jrd9HoG0LsTvsJr3oy6PGn1ht/34gkNr5g
 MoMt7d60iGjD3C9wDV4WtNw5Ehl7IUsNTrn+mrqbfjb9gYgzy5dol2ulpbO+VyyQwL97xL77Tv5
 Sm9j1pinDCDbjZsTwQ6vD6TQ6ATMLmw7TR57Sg0NFVi85hb6U21Zw5gm/cklCxxpPm+UYxswc2L
 gyT3gVrfY+G/Kk0rkR7ZSj1c7lSoBruFYWJQYboDJ30pP9JiaDh8HU2Z4Ie0f8XFU1IcjV22m4t
 Z4/c7gHzxeKecq2oEeQ2r8qeDJf+cNoOjPBynqqlkMt7JdJxswn/9wDWtTsVHns5+7TpyWOrkPe
 AdRJrtw/Zhoe0aIq6bg==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b217597 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=mTUWZjoPrKRc7TSpsEkA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfXw265xTavH2Zg
 kqZeu0CDlM1kvRRTNcbFxLmD1aYMEi+CaLTyLdR1EzOPzP9Qy5NbT3pM48D0rW+4ZM5+oGpeR9T
 gM6Qno9RFv7R7FbtATpzhSlWegy3Lc4=
X-Proofpoint-ORIG-GUID: iuEPQm8MmfOGpHH1ajzPaOm_hbgKSfCN
X-Proofpoint-GUID: iuEPQm8MmfOGpHH1ajzPaOm_hbgKSfCN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068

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

