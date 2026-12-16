Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380802;
	b=XUTFLuQov33UPZLgsLvftAwLwcTSk8gmV8v4CNo1ZtfzXr9+qkXwo/W805vnNFF6EBP3
	 k6QZatUAmP0AYroZ4E+g+kfBckiU25/ClQ3QF3DSCKTvQ/LntbfPnJDU4EoiUtewF0P6U
	 H3SQve6FcEt0yKS0C91+GF6JVMsnFqjtqEolnyoLj96Fu0wyEAIXp11V8eo7ECIUIlw7p
	 h3xPHBy1CCgf5Vf/kosRdB8kXsYm2VGmHNr4bsRq4xr7ayXx5mSwJUfNEgkWrQfnTrUrD
	 FNMVZY9Ha21To9sA5DpkNCeCBG/mBM7aDiTWXS3B9H7vhRzE3htTtuugKUAXCBXXVPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=o9u+P6gEOgJMQ/GpjtpfMXAP39rfA350kQ+iNcn85o8=;
	b=XwnUmsxbPslRitdhq/4TcUSWfF8y18LaBxY7Vwj1CUMoZC+FOhkVLBNsXcEdqoeFcfgt
	 btuHdznEbIDZMB0WvYlOx0vdzlDWjF1LRa05TpBFmSIf2G9bJZGJ9c8YEtlUyxSseGMqT
	 7fKx5vnfz5aBsSvfM34QDuySGkG9SUFnM+mqkWMISWgIInC23rZUkLzV7wWbnKkK3LneQ
	 mgZ7q4H/RBICOEnt1cA0BpeGJmoPT8JyBZ5ZRd8sR+QAiMK41IzJeEpZ2qbO+mmTc52k1
	 PrgpAjtTjld4kwItvAE8i/NJNUFzO2AeOUPThBXqy4BbplnL315s1YNh7DqBFL7HFEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=im4q+eCk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JVWa9gTA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9723D606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9723D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=im4q+eCk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JVWa9gTA
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGrmb2376142
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o9u+P6gEOgJMQ/GpjtpfMXAP39rfA350kQ+iNcn85o8=; b=im4q+eCkq2jmNZVy
	2KeAefL0KlMsrw+YJ+TITrStjElTbSYaZf4sBAkzvy36C+qiKbpbhfTqDFzf6trU
	xqiWvq8deKQMagnsI4s5ucowRfcJi0UEmS1BsKalBgJIA0w2Y/0fxJmRVM8Rbkf/
	3hLqnbbjQ1bcZ4Qpxqr9s1h77YPgu1NTo8d4uhSd+ZevOlj9vhdL/+pBJcAY1oiS
	zci0HGOKwrhwSla+K+qfPaLjIsOGxvJfbsaKE+jivQI98ogImZclrVSvK8fVnB42
	bnP+NlDl9X6odAiWR/I25jl0LYHkWfcrN5As868a+byMpF7+q4T7InrXwTV6TQMj
	Er0rBA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f12wt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:40 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5364f562140so26395441cf.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380800; x=1797985600; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o9u+P6gEOgJMQ/GpjtpfMXAP39rfA350kQ+iNcn85o8=;
        b=JVWa9gTA1bi7IYByFdTDpfbGGgRxknu83+/9GJ0vT7ic8WafRalmo9YFlgsivU6Rro
         dw3MPI7AEHPsB0HLYNCi16XA/YmUE+tJhz8PDxHoi/gmkg132ZFRwpaOUO0Uv2Ryjy/e
         NARvg7H3uJHs5+3r6qqcM8OYJnzxbi6PoZ6QHmoz9GHlbfOiCT3fjurL95LJUGmHxHeP
         Xjt0UmJlbsNh3QYUNX/C2EJ0jYm8e9BQWX0P/k+Hopy57n5S3R6zVbsmZDhRCVMBeC/g
         8XwaSPBL0VL/xbd6/E4ZjsjJ1xu7h3KTDkPdMtZ3k71JvIUkUY5b9Qf2wQoFWuAhxyAm
         95kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380800; x=1797985600;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o9u+P6gEOgJMQ/GpjtpfMXAP39rfA350kQ+iNcn85o8=;
        b=mJOhBuRi6wOumnhk5+/PWA2prAeeVy9D9f9nEglJY+Un8sRFD50s9VBrdBIMPvdEH7
         oPqoeJchbbViRMU/i141YIjRfUOL71xEdYSQFLG/RdlgEP3vpuljvl+HrxLBDwbADFis
         9DKjw+sy0ic5YZknSK4Dyhl3gIBpHkhLkdELWs4QqkvzB8MVFBa7aMIe4h+DGqIkzJZ0
         ei0T0UuH+5AmPH1uRxElrBkXBcWJDWShpN6JlJvQcc9msJ8wTsHkaGk6RFNRi9cKQ24W
         EUwyPbF9nZxFAOX9VJL120do6qvvVUfqMcgvGX1m8kBRjp+c40dku/Ys4uHOWImfTJEf
         mjMQ==
X-Forwarded-Encrypted: i=1; AL+hErEvd/hjEAP9ToPvytUxnG8vOznFd9fMlMLgNCjCwJozDiq9KZ3tUqD70QV3jS86ky0nf4YsBYi29sF/@vger.kernel.org
X-Gm-Message-State: AB4q+uFvauxEVGxR81ppymi6rVYmSxAsyWU6NRBDfNJ43OAXDKm4x28s
	c0r+xFC4JpWOAPEetGzzWRfnzRCfcODF0aw4SVWAmg6mye93bvHeHk97gK6w4af1Op4fyn6DUxc
	7X+fZy5Hegr/dwl2omJcuk/+zkcGreINVe90glTUzbbBQDk+5Nd/jl0ZArVNrSFI0
X-Gm-Gg: AZFdTZfYtIZrLJhh12eniFdDe4eLDrYOWRR+Bmz1coZ72rwaMt2sLsZ5pEu1XeCGLZf
	Izqpi4uiQtA1QOhSrOIHBS7ZySc8DRKpK9ftBJ+vtvww+HPK4AYmnN/Dj+A9LA8X1jqajG9OYbS
	yiYTWNblT+AYZgeQDMYPBpa0Jp4zfg5ol7HHKeVi4NxAUoCiD92+2I/llBKWt/i5DKeq0HI+0BS
	fbLBSzhy6I7OscMfjxEq1pJttmsC7URnqqul0s9RqHcLne81Fboa00e26OFPYS03AEsAD0I/4+i
	ckE2U+wTZ87P2E2oU+IsQcuGYGmm94tZDtqbO6mBKH/X3rXdbaUG/cTiK8xK8ovGFXMaVVumUi0
	ZUAZGWhCDaI3VPhfCX2po0hKvV+C/xZW4i3WUyRlAVRKtBaJwgCqU9q2iI9M0rczZJ78GL/8xGP
	J+b743tx7m6p+TwxsgYnl4s21Kum5mf54KnrVKJsyjxwQJJAOAE+7lotFqJ8hPgD7/2RTeStZP
X-Received: by 2002:ac8:5d54:0:b0:535:eac4:47a5 with SMTP id d75a77b69052e-5603fe27cb6mr6200801cf.41.1797380799619;
        Tue, 15 Dec 2026 16:26:39 -0800 (PST)
X-Received: by 2002:ac8:5d54:0:b0:535:eac4:47a5 with SMTP id d75a77b69052e-5603fe27cb6mr6200481cf.41.1797380799045;
        Tue, 15 Dec 2026 16:26:39 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:15 +0200
Subject: [PATCH v3 08/18] phy: qcom-ipq806x-usb: fix the SS PHY lane
 override field masks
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
Message-Id: <20261216-msm8974-usb3-v3-8-22f424155c58@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2033;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=UoR+glayrXKR6ILxNYjXutLiehRmDeSU4RVS4R67/q8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqpBpmgrykXHv79mF4uATXRGQx0o2ZKTSqsj
 5UH3UNb59KJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHaqQAKCRCLPIo+Aiko
 1cJ2B/4tbl54gRAhmMMVwuXG0VMlgKd5oVoHKiIDeTweZ/Jn96HVFYE1+/mE5C2CG9cKtP/RYGa
 NH9ygl5zdeZFlX3G7qSmEH/EnkS0N8UBRxzAY9T6qqPutMF9g/AjPsSJUpkbeNV8pPBCXMQQMwc
 A7ykFjfEE4y+ajnxlFZgHMnXsiEnqOUuiQHJ9cx385NT6rt4lechRzo8WQ/pOv//w8/1Y4mdCh8
 8Bhe99R1yBH77enSeLivA+sdEk9FNGa6P0lT3drjv5ZOKBQOyMvJmCyZCLzj1oEDuYPHtcw2c3L
 kYVrcFL3JipRBui/03V15c84ZnZQx1J15iVRJMX2XacBaugw
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: Ky0Il9M-P4LmZH4FtREutZKm-M7gHkBq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX/i2nSPbVj+1o
 IXmuUEszXfD0OHtcR6KFHY2yDzhScU3Z+EW3R+gzZVr0PrHVuy32QiCQGnhrodoCjGpxNn3i5Y6
 Ks4CXouN/PHDLhBnYTf+bx5YwTLe02wQIw9rfoKWGielr5I10uvFA/plLwLdxiApg8hRmfQT12z
 DMKcm0wYoFL7rOaFdxRmQPa9W2rXpmypieaxI/b6fr7wwoNK+7DlzwCQFtdhujrE3lSivF6SHl1
 xtMOmMt0e7q5qwnSNIiJhBdVm4hNXcl8IKo8Zhuitb/UpKHqpLwfGvhCyKpu0E/vurXZVwK3Afd
 zozpCWdB5I+S7+YMuwafI26JunbWRxw/+KbE1ma5+koz/oo+NealGNUphKJCP2JWdgn2inCRTW5
 bYZUXyzTQAABv1OacjCttVoYpkUKh/L3VEbQGQS25Jz2XX/0q49MapLXJgMnurg2J4PhxQDsdTX
 IK6dQgxmHOJt3QWN/kg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX6QYABuktEViz
 W7YK1tCGfe+ScNxJgO0MveBV9RfsPm1lriY7mh4Zrbb2ZQgmca8eTDdlGCfy8Ogjjq/UlXWYmpA
 L01mnjQiGR66AYvEtpyauMPWKjyjIGg=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b21dac0 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=6sZ6Y-uS-SGwMHtcQZoA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: Ky0Il9M-P4LmZH4FtREutZKm-M7gHkBq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

RX_OVRD_IN_HI.RX_EQ occupies bits [10:8], but its mask is coded as
GENMASK(10, 7), overlapping RX_EQ_EN_OVRD at bit 7. Clearing the field
drops the override enable that was set just before it, and since the
switch to FIELD_PREP() the equalization value is also programmed one
bit too low: rx-eq = <2> on IPQ8064 ends up as RX_EQ 1 with the
override disabled.

TX_OVRD_DRV_LO.PREEMPH has the same off-by-one mask, GENMASK(13, 6)
for a field at [13:7]. It is harmless as the amplitude at [6:0] is
written afterwards, but fix it along with the RX_EQ one and use
FIELD_PREP() for both.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Fixes: 260f99591c8c ("drivers: phy: qcom: ipq806x-usb: convert to BITFIELD macro")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index e3b1e7a1666f..ede53e1de00b 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -87,7 +87,7 @@
 #define RX_OVRD_IN_HI_RX_RESET_OVRD		BIT(13)
 #define RX_OVRD_IN_HI_RX_RX_RESET		BIT(12)
 #define RX_OVRD_IN_HI_RX_EQ_OVRD		BIT(11)
-#define RX_OVRD_IN_HI_RX_EQ_MASK		GENMASK(10, 7)
+#define RX_OVRD_IN_HI_RX_EQ_MASK		GENMASK(10, 8)
 #define RX_OVRD_IN_HI_RX_EQ(x)			FIELD_PREP(RX_OVRD_IN_HI_RX_EQ_MASK, (x))
 #define RX_OVRD_IN_HI_RX_EQ_EN_OVRD		BIT(7)
 #define RX_OVRD_IN_HI_RX_EQ_EN			BIT(6)
@@ -98,8 +98,8 @@
 
 /* TX OVRD DRV LO register bits */
 #define TX_OVRD_DRV_LO_AMPLITUDE_MASK		GENMASK(6, 0)
-#define TX_OVRD_DRV_LO_PREEMPH_MASK		GENMASK(13, 6)
-#define TX_OVRD_DRV_LO_PREEMPH(x)		((x) << 7)
+#define TX_OVRD_DRV_LO_PREEMPH_MASK		GENMASK(13, 7)
+#define TX_OVRD_DRV_LO_PREEMPH(x)		FIELD_PREP(TX_OVRD_DRV_LO_PREEMPH_MASK, (x))
 #define TX_OVRD_DRV_LO_EN			BIT(14)
 
 /* MPLL bits */

-- 
2.47.3

