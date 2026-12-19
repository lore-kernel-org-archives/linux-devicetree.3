Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678789;
	b=s7JOu+WJJGZ8KRweluQkvRixCgtbgd2uOeWA+K5SUN9W0/13agUw/DTgW+w9vzMOGg+j
	 1q4I4LmTVR8audQDtX4BNcTx/ECOxkhpy8pLcIlAdVtaAuGW70iTql/ZlhZ4Ul+kQsYVy
	 4KYG/2Na3mihbV40qjRtdSF/DfZjuRtx7wG/Fy8c0VYA4EhtW9NvX4r8R/y/ddXFEXm3N
	 sNZwC3YngGQ6vcGseOQT/gGAo0V9XcsX5tuloyjMfQarEQ3jUmk3H+QeLV5Cc4srzYDJp
	 CngPYcYb+BxTn2LuZ+mTFS7Ep9BMiGATuGRi8KUsBzxS1/B0GM7t2IHx/iUJcO3wXNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6wgyEWnDbAFcH/Ey7bngFvIJhutQa2h4kSLM5fW7yAs=;
	b=BmKOFKyQN558mLvu7uPvGkpyaBWBRywqTAyC0Bq3sNMWAmwg4L3gs2q8bsyTlf5ZU8Ru
	 yQOPQtjhhtErt2bfB9yNlOQx/R4AH6znT6OuwYUou2YVgyS9naX8c4KRfT7RvbMZjw5yr
	 3PKTvTrvMRBMX76uVUZ63x5bU+y0PPTOa5q8TN0ZOgcnpltgSXXIiwXVz648l+mrcknpR
	 yCFTE4J36RYDQx2nZKRYl9OjE0QsiA/WOejDYjQOyVOVCDCQXiAmKA5yrB3vF56LZFjGi
	 QQaY2LyKYy4aq8xyono3GkpGZmnUql/XygGIFkftx1HLFcVI2qVJgNm+kZzcKPZvbPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BGoYqgec;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LLh3EdVl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D7B2606A68B
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D7B2606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BGoYqgec;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LLh3EdVl
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u9vX4062565
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:13:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6wgyEWnDbAFcH/Ey7bngFvIJhutQa2h4kSLM5fW7yAs=; b=BGoYqgecBbD7wBQj
	uOIVUtifmEmNn261w05jgeROolqpdXH2tIthwBEBRpDOcxBbH50opT6BHYi+8uZ1
	0L0XjXMba8t8NLrwvbwbpAQ4WR19vxpr4RdFGWftWsVOiKoTbo6RK9VKyUmZ35Qc
	3n9XFDjkVk8al4UOYgCD+Wk2MTHvdybG48iLJDRu+O6zew38IXMx/bizwGARtuQl
	TkQKPi/jAXgepHzOuL+vrOsc+4r6uW9QtAj/RM0MApjTZk6UVL7X6ubeDmMQP2TP
	CBWLRj4Tt19DKaF3cpmD4IdKwWH5p5Eh/ctEiqYpoFoGzBelUZv5oj9b2CFWpZJ7
	GRzNJw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj540r9j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:13:08 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f3969a2a7so511643485a.2
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:13:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678787; x=1798283587; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6wgyEWnDbAFcH/Ey7bngFvIJhutQa2h4kSLM5fW7yAs=;
        b=LLh3EdVlihBxHw43Is78pcBNKaqclADZ2qwSeFJBY8CQH6RsqqRaXOqvvnGN3Zg1We
         g2bvnofb9mzjOBqLNjFfSpDqeMzEuiE1AfV4jhxSjpoQyn0JU0N+Jdmf8UDqEsnyqnUB
         gLH4duyVtQ9Nkbf+maVyOJAsPXieT6mj35o3PiztZsg/hItwb+ZbMPpXmr4BROXUK5nj
         7Zb1J5t8EuoaciA+BImIMo8XnKlf66kCNrtK14zjbwmMYhi4Ivc7cCurp15Ko6EEcZLN
         rlnJoro/5LOko3Pl0K+mE7b8yNl+c61Ty2yf/64irrQwp4X4EzlF3WSH2q8Jd69P2aR7
         gBAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678787; x=1798283587;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6wgyEWnDbAFcH/Ey7bngFvIJhutQa2h4kSLM5fW7yAs=;
        b=o0Fe20Vow79UbmVDKNf4GHynDQI/7mHldSQqtm2ZBRVU8XDKzX7Mzdu4l49/PS/hga
         u5/lwDQA73gV00/sXQv2HiB+RMSGRcjeXebrJG9T4wyOhE0xOIt/+ibfvfPuKKrcvCkN
         62yGEaEvHT+CrA2gQbZqCApLh1AKp+AXy/olgQ1NTMQfFdE98ekxMMgBap+O2rieLU9O
         MmKKKWmUHYLI4Bo3FXjDwKTuPEIDVV8zWpSaU4TIQ8hB+lvi08c6BMK/tOsXZOYCv9hw
         8xdcrqpSIM2BGvoSawHhi7On6O09HlhnFP/n9BXRRmIu2hWYfFUVFs91K/Pi2FPm74dn
         s96g==
X-Forwarded-Encrypted: i=1; AL+hErFJmxHHWKUuWS0TLN5bf1R/TFg9oPptsgmLUhMjaUsXJ4Ih1LPQTpGR6NB5QPoKsWEWS5YK09Y0Pbm7@vger.kernel.org
X-Gm-Message-State: AB4q+uGKinZi4Y7OTAcs36NJhz8AzZnqAJ1gbLYO7WTJzNg05TiMEeVT
	fRWMDdaf511cUEg1BxhD3gaLikv9J9bWEDF96pPsmQE8pxoJk2JJkxijimDwoT2rnZ07qV/dXKZ
	5d2LWrICS+BW/T8klcrFuNOLAeT+7hAkpCsYDoH8q5EUieAp/ob7sEDTKEwUKkttS
X-Gm-Gg: AZFdTZfI4DITRdeDf/saexbn0feSonXfNkL1ZIQvBW7UumJ8sOgvbYnT/1NZMqr8k6M
	6QhHgdzH8bU3eKzqmDUCGxX3XUmiICWMnCzEpv03bOEQ6kTt1PiPrVLKf6zC3OTQsr6mWjXKG/8
	LeSSR+LOqAma1HU9ChBs3CPvZ3sa2sKmS1I8nSBsiFNP4ud6YgRx+ytpjm91Yan0GB/98cMn8bF
	TDKrVl3JmsDFdQ4YluwAu//xLEl7hOGKLbS7eYUYn5RwthqP9CqKhyuxeZ7GbSNMsmRobZ+soBy
	sGq3/VgmG+Hk56P8KY2bg/ne3c0Z6xrkhtKln3owOUsvRB0mNvJudDeuDUMysH72Nz3nSL1IPlz
	y5Z+46Uq/xt4vaNP5wbqGEEVeTSl7KUviLbt/y2j2Fi1gZfwTwAx3lYymSMYJDgOofJ3EmR/MPA
	affVW2vSVc129CJqfM/TfL96QxRpGJzOGugGwBZmOWLQarT65yIGJDdITTG1QAG+Ytmvf6TAHe
X-Received: by 2002:a05:620a:2a0c:b0:949:5e61:97f with SMTP id af79cd13be357-951dea5f6e6mr250045285a.69.1797678786929;
        Sat, 19 Dec 2026 03:13:06 -0800 (PST)
X-Received: by 2002:a05:620a:2a0c:b0:949:5e61:97f with SMTP id af79cd13be357-951dea5f6e6mr250041285a.69.1797678786395;
        Sat, 19 Dec 2026 03:13:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:13:04 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:12:57 +0200
Subject: [PATCH v4 1/6] backlight: qcom-wled: fix string detection
 brightness on WLED5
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
Message-Id: <20261219-sm8150-display-card-v4-1-693ea967f968@oss.qualcomm.com>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
In-Reply-To: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5210;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=oj3Vfz/s0LUp4lv3/cV9ZvgTGuyfd2NsN6+qoQCz74Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJma5iCItKqEgM4oPneovQY4t0Jv6QorBbgcqr
 95tlyBwtAmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZmuQAKCRCLPIo+Aiko
 1cK5CACneiUxJ0DcnKXV08eMrNKaGM1v9ryzWNRJmfh8gLCOX5nEMkNFHCL6/mQREwtkaXZxLw2
 EUqaODjYjwqn9xOnws40z7B/QtDDLeBR5m0Pr4DL+aMO8A9s3JyIfLRJai3DXvUm3u48uTRoal5
 p0uMAvpfpd7afIuWYSOftXMBbkkep3SWtm2aC2qFNGSv/Hqx0CPQ1Njk9ifgdbSeMtud/tqM0Ro
 +C+mEAR5aoZyFF8CeV9tz4bWwNWDDOxep0ek3c5PZsTNBMfFKYt5SoO+0CY/Sb5Ji3qlMr/edmI
 KAc0wPqrwfIOfoePUHwaLv63CDJpQvkk/SYSOv25tUUXVfNB
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX6bNKmF5DcT9d
 qv6EM2TcdwMvWHUCUTYv3yKQjgywDce9TkV63n2Hp0q+kyk9nqfkXgFrP4cmTN2SerPAzqTnMXv
 NS9sAPU6y0uy8o0DLvKK16MSM1HC5p56kbAlBwHObG5NfGhrWkGk01lCkcFIyq2TAe9r0tzrRGj
 vxm6ioAaM+BQNwMIkaWUubVWYxLysKAUjFkMqns/VR9LdXJO66R4zuG8xfeKw8n4Br5gIECiT6U
 Ds5AWhKqTUx9OtBNmi551Mi8j+aUv5KFhHidUFwAdhBqdsECloGYzw5ycdA8YGhDt6OCEFTm5J3
 DKExv6F7Wg0a/FS9FXBhsCfYxMd41KD8m9ltO2B4cYasC+YS2FI6NjPLSwS88uIPaXA7E83D5NF
 pRdoPGW9m3FyElLSiNNiwAOwFyQ08Oj3bMsK5l5GUvu1SFduG3dmGXSwDN7i0xl7vIS/D39jo3u
 V+ENUVtSz4wJkdCYNkg==
X-Proofpoint-ORIG-GUID: fbUyKeHVLpVf1_Uwm18D8XzygfIFl4qu
X-Proofpoint-GUID: fbUyKeHVLpVf1_Uwm18D8XzygfIFl4qu
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b2666c4 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=MVWAueR38zFJoML1kM8A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX5Cj86iRmaNbb
 +vgSOvJJkW2B+3yKetBAXoPM95rsMUKGjgJny1kd7AUK5LqhigfXJyszmF+CaqnU/r/g6i9iyeX
 hZ5hHCY0kSN2i8ns6H8iaMuPcCh6cDo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

The string detection sets the test brightness through
wled4_set_brightness(). On WLED5 that writes to unrelated registers and
the detection runs with whatever brightness has been programmed before.

Use the per-version callback. A WLED5 brightness write also only takes
effect once the module sync bit is toggled, which so far was done by
wled_update_status() alone. Toggle it in wled5_set_brightness() instead,
so that every caller of the callback gets the new value.

The detection can run at probe and restores the brightness the driver
keeps, which is only read from the hardware afterwards. With the sync
toggle that would latch 0 and turn off a backlight left on by the
bootloader. Read the brightness before the WLED5 setup.

That brightness is still 0 when the module is off, and
wled5_set_brightness() raised any value below 0.1% to that limit, so the
module would be left lit and the backlight registered with that
brightness instead of the default one. Clamp only non-zero values, as
wled4_set_brightness() does.

Fixes: 62a1d3f623ac ("backlight: qcom-wled: Add support for WLED5 peripheral that is present on PM8150L PMICs")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/video/backlight/qcom-wled.c | 65 ++++++++++++++++++-------------------
 1 file changed, 32 insertions(+), 33 deletions(-)

diff --git a/drivers/video/backlight/qcom-wled.c b/drivers/video/backlight/qcom-wled.c
index 6643ecc96576..a012ac2534a7 100644
--- a/drivers/video/backlight/qcom-wled.c
+++ b/drivers/video/backlight/qcom-wled.c
@@ -270,6 +270,24 @@ static int wled4_set_brightness(struct wled *wled, u16 brightness)
 	return 0;
 }
 
+static int wled5_mod_sync_toggle(struct wled *wled)
+{
+	int rc;
+	u8 val;
+
+	rc = regmap_update_bits(wled->regmap,
+				wled->sink_addr + WLED5_SINK_REG_MOD_SYNC_BIT,
+				WLED5_SINK_REG_SYNC_MASK, 0);
+	if (rc < 0)
+		return rc;
+
+	val = (wled->cfg.mod_sel == MOD_A) ? WLED5_SINK_REG_SYNC_MOD_A_BIT :
+					     WLED5_SINK_REG_SYNC_MOD_B_BIT;
+	return regmap_update_bits(wled->regmap,
+				  wled->sink_addr + WLED5_SINK_REG_MOD_SYNC_BIT,
+				  WLED5_SINK_REG_SYNC_MASK, val);
+}
+
 static int wled5_set_brightness(struct wled *wled, u16 brightness)
 {
 	int rc, offset;
@@ -277,7 +295,7 @@ static int wled5_set_brightness(struct wled *wled, u16 brightness)
 	__le16 v;
 
 	/* WLED5's lower limit is 0.1% */
-	if (brightness < low_limit)
+	if (brightness > 0 && brightness < low_limit)
 		brightness = low_limit;
 
 	v = cpu_to_le16(brightness & WLED5_SINK_REG_BRIGHT_MAX_15B);
@@ -288,7 +306,10 @@ static int wled5_set_brightness(struct wled *wled, u16 brightness)
 
 	rc = regmap_bulk_write(wled->regmap, wled->sink_addr + offset,
 			       &v, sizeof(v));
-	return rc;
+	if (rc < 0)
+		return rc;
+
+	return wled5_mod_sync_toggle(wled);
 }
 
 static int wled_read_brightness(struct wled *wled)
@@ -392,24 +413,6 @@ static int wled3_sync_toggle(struct wled *wled)
 	return rc;
 }
 
-static int wled5_mod_sync_toggle(struct wled *wled)
-{
-	int rc;
-	u8 val;
-
-	rc = regmap_update_bits(wled->regmap,
-				wled->sink_addr + WLED5_SINK_REG_MOD_SYNC_BIT,
-				WLED5_SINK_REG_SYNC_MASK, 0);
-	if (rc < 0)
-		return rc;
-
-	val = (wled->cfg.mod_sel == MOD_A) ? WLED5_SINK_REG_SYNC_MOD_A_BIT :
-					     WLED5_SINK_REG_SYNC_MOD_B_BIT;
-	return regmap_update_bits(wled->regmap,
-				  wled->sink_addr + WLED5_SINK_REG_MOD_SYNC_BIT,
-				  WLED5_SINK_REG_SYNC_MASK, val);
-}
-
 static int wled_ovp_fault_status(struct wled *wled, bool *fault_set)
 {
 	int rc;
@@ -495,17 +498,6 @@ static int wled_update_status(struct backlight_device *bl)
 				dev_err(wled->dev, "wled sync failed rc:%d\n", rc);
 				goto unlock_mutex;
 			}
-		} else {
-			/*
-			 * For WLED5 toggling the MOD_SYNC_BIT updates the
-			 * brightness
-			 */
-			rc = wled5_mod_sync_toggle(wled);
-			if (rc < 0) {
-				dev_err(wled->dev, "wled mod sync failed rc:%d\n",
-					rc);
-				goto unlock_mutex;
-			}
 		}
 	}
 
@@ -652,7 +644,7 @@ static void wled_auto_string_detection(struct wled *wled)
 	}
 
 	/* Set low brightness across all sinks */
-	rc = wled4_set_brightness(wled, AUTO_DETECT_BRIGHTNESS);
+	rc = wled->wled_set_brightness(wled, AUTO_DETECT_BRIGHTNESS);
 	if (rc < 0) {
 		dev_err(wled->dev, "Failed to set brightness for auto detection rc=%d\n",
 			rc);
@@ -792,7 +784,7 @@ static void wled_auto_string_detection(struct wled *wled)
 	}
 
 	/* Restore brightness */
-	rc = wled4_set_brightness(wled, wled->brightness);
+	rc = wled->wled_set_brightness(wled, wled->brightness);
 	if (rc < 0) {
 		dev_err(wled->dev, "Failed to set brightness after auto detection rc=%d\n",
 			rc);
@@ -1783,6 +1775,13 @@ static int wled_probe(struct platform_device *pdev)
 		if (wled->cfg.cabc_sel)
 			wled->max_brightness = WLED5_SINK_REG_BRIGHT_MAX_12B;
 
+		/* The string detection in the setup restores this brightness */
+		rc = wled_read_brightness(wled);
+		if (rc < 0)
+			return rc;
+
+		wled->brightness = rc;
+
 		rc = wled5_setup(wled);
 		if (rc) {
 			dev_err(&pdev->dev, "wled5_setup failed\n");

-- 
2.47.3

