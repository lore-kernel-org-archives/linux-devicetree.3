Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354910;
	b=odKA99qlYFfAuLYfgkWXaOe67l6Sk/PbadFh191bmEEPGwaMr3bPPS4Pz8nL8Zr1Mec4
	 4QDkgUu4tpGvTc+ef3Ut8VJ7K/vH9vUjyzzwg3FbENMx4mYE/HaxWyN5exZuPT9vKQn3n
	 2oYWzgtSA3xxTQwuE5JafHi5So87ifu1noRV0YEryoe8KiZCxsEjFJA6MtspGqRvUdi6N
	 N4WxsJggyU+xG4PKtX7YMbBktzyjNP/dRgj2QWWidoupamZ/daGCa+Fm+bHeja7Xpt/5B
	 CzhCgc1f41t0BaKafWc2vSzucFGyv3jK0Ro67/UMeUqzu/D7MIbBxZhUzqzuaIsoMIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354910;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wrX3nLnAsHDdT2AzvYF4h5EGLIok5b5k+N5nfxr5i1I=;
	b=KMgmsXZLOfx/aBbE7cYDKBMOw/ZG1sOvGQpwquzDzSeIDsBZcUkAAB8ocCVj54PQRsaR
	 iVurHLdnJAnbkuLyrwnWwT8jkFCCygVt7ORFrRt9p8MUmsdN28moEIWH5OFMZt+igmWUm
	 nESCBobdhHhnTRya+gaSx2I8+kS0PJKz4pXuGnSFy1B9T64DLwjCBLbFRMP9+S2kM9nv4
	 9AZvGe8u+V3umhcOvaS7lS/c6rxSLsZMp75STXhMXxN07e4bPx/eXouWfmjM7z4L3evGt
	 Sgv/mXevTy6QWMp45oUOlWRK1KWYHTlu4DtSihAL/JDu2jEaigf4PQ0cJhGXvzZXnZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GlTqkrP7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TZBbcYJC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD51606A32E
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CD51606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GlTqkrP7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TZBbcYJC
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwK5q1406962
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wrX3nLnAsHDdT2AzvYF4h5EGLIok5b5k+N5nfxr5i1I=; b=GlTqkrP7p4UZJrzA
	I+bQbVIdoNPGUhay1uNP3CGEVjXICWK2KC/ALA9m7RuU5ULbeBJ8LG2CTlJzhpsi
	wG4rcJQT66uPe4ZaVMhxhNzLOzB1llcLqCnN1xfCov1ayChQXl40hbAwrgvFaFah
	9AXKd5nNECMmIh2zF3ojAvDj8P2dvsgmU+u74a3NjLsvHQMACWzBdW1ELFP7TOCr
	5htiGk9/ia4YPRm52qBuEcwzJP88PhGgofFSaxB1EmBeSgQpJnhA/hqtHoiizEYL
	jydpZM90kqSBSyZFj8FV5bawaLlwVbYv/MaQVzKY4sDY9JmdReI2VqeOvqgF5PCO
	2Ha/yg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0b1rw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:09 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc06b9ca9eso95765137.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354908; x=1797959708; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wrX3nLnAsHDdT2AzvYF4h5EGLIok5b5k+N5nfxr5i1I=;
        b=TZBbcYJCYu35h7ABooMr+3thr3+cMczcDzjtg2OEEobZJKz1P8Hd/XLrUfCiA7QltI
         beKJxTjZh/zS2CF6Q9/hp3lpURIQoeE8HYps1/a7tlsKx1JOLQYn8/eipgBaTMoQcVG0
         bddliG/hC+egiMZGN/EDkGSnB4j6IE90GSkF2PtkKMav1ONaGuh6S8mGOnYGxRrWD0hd
         KwFEZ0CmiVeynEAGdwTW5HbnmOtbR38MOB8b8uX2JmD42tAwS+JP+kl5T/apeMQppFR/
         uuWEfPdSjg5H4V68GmN8hIkXniaa2QrOYREQmCQF3fMBSAyaPuXxsd9Z8R98DSjXxYOE
         Mr3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354908; x=1797959708;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wrX3nLnAsHDdT2AzvYF4h5EGLIok5b5k+N5nfxr5i1I=;
        b=VE1fo+RwuJQmQ4IeakbMfrN9a2OTukBjE+ne5jildbcdT83eb6ftWMZIQaYrw9QvRi
         vKPaDOhPKa9Tim3PiwfVmrMVEUWbIUNlLjoElHaxRSlV0eLS5zWIDecXjFR57Zrmloz2
         CV5Zfbrzrfxf1MgkrVAwN8bEZsv7UTZDJTs2voXnFTMvFd1A8t7ebVAVZK+sS6VevPPu
         7rj81KUG6FYflLs6nt/wrI8aWsK3Qdcg2rCghX1II9EggQBKbMZMASfaf2lecHwpMxiF
         A+RRnM/q1sCnwboU6nemMm4pYLwyNE+VAHSPkNvW2I7hDfSSr0lMPkplkYQ1MrAiIJ4c
         VNCw==
X-Forwarded-Encrypted: i=1; AL+hErGb4qZUt9HUwhlWjJUhuHx12r4ItftYHebvffrXxKqxIDdJYVxGvOsee+4NcjIxo50yP+DPWxqk0fai@vger.kernel.org
X-Gm-Message-State: AB4q+uFUse3ZDxpalFbD1wY2COJYj2RaKgk9e7+X0jpxbXprVCVwTc1F
	mY8ph9T1uRz4rSLqKLcjqFoq3KQH9QoxbEcpyIH8vjrZJ/mVFaTVgV6RcXKv8S99XyCMifbD9C1
	x4RfMv/P1rXc4MLMbDTVwU2TcGesxvAbVNdfcm/P7XtdNKQG5NQ8/dY+zIECZ6Spl
X-Gm-Gg: AZFdTZfiLRFdduR2YqwfYPl9M+hmvbnkFaaXloL/OzDv1HLQ5Gh794cQPCE3K8Pknfy
	5u9OiFDWlXpCgsfjpxQaAxzVKbqgbgA1jlWp3Zb1/vhjF2nXjnis34jvByQdQjgKomCawtAyhWP
	9avzvHf90OvtP1HAfGktZfQGYhXVAoQY21J6FA3pNO6eB47EiF6Ft9q647B4vtrcjXswSVVKi5t
	Bhq2NjEunhKFwPyjWPNss5lfxWeNIWmGTXo3gWE0lQpRbRyfjTi1bLBxX3vytGPjoudGFYdefMM
	hooF34UykPt2xxwr6dEXGqs7kNJV5aCvjndNttF6j0D0Us/E/N6gu+uf6mTyhqIuyNdGDFLoKcW
	o2X6JPEBV3C6tZINx2cAxga9v9cm0fJspwiVv0PWMRkukSFiRxLnJtbtP9wPc18yKtA2U3FPe4T
	umkOtJ2SS3Sjy+jWrVraaR6mxsA8AsLYxQudDWH2vUKmtffaAkB7d8YYhDC3MVZMh42FrjLTic
X-Received: by 2002:a05:6102:580a:b0:7db:241e:c31e with SMTP id ada2fe7eead31-7dbd02d0ccemr71352137.36.1797354908251;
        Tue, 15 Dec 2026 09:15:08 -0800 (PST)
X-Received: by 2002:a05:6102:580a:b0:7db:241e:c31e with SMTP id ada2fe7eead31-7dbd02d0ccemr71326137.36.1797354907655;
        Tue, 15 Dec 2026 09:15:07 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.15.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:05 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:46 +0200
Subject: [PATCH v2 08/14] phy: qcom-ipq806x-usb: don't ignore errors
 getting the XO clock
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
Message-Id: <20261215-msm8974-usb3-v2-8-355309fd8af2@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1581;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Ie+HQTxP3XYoUSFlTfHJnJeAxOBIE+w1wSnm1WJ+bSc=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZiadsPmcuPd7683H3KIvNt2clyP5XDSz7pHRXc6i9tE
 nljwT/ZTkZjFgZGLgZZMUUWn4KWqTGbksM+7JhaDzOIlQlkCgMXpwBM5HQT+z+Fl7/8ThjHPq/R
 dZW3/B80ed4zkaDF3LWRLhLy73mKlTrdnu+06A6+58j0o3le/CbF/Smue//NmjBv26VQcTFft9K
 ygrNn17mblXgmianc4Og6k8l6scxImXXiYR1fzdVsug1lJUm6wWyHD5hu2Bg1ffpy84WvIub8bW
 FTtbNz339/buYvBbnYG6ENmbr2yXEPfXVO8BVG2515wTdVN2CRX2qMfg7frw/buRQbYm2rVs192
 yIjmlv4++mVQHc1I0m9mkI3ozQrbrafGfvnNK73PTxzwrG8e//efdSfLG+w45lvxiLDBy337ola
 JvTrzTkjdHqullzFo2MMs5jyP90z5Uuu+7fs0KqnXCYWAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX0sdzrHcGonsl
 uXUEegLuKTYtEBtaAgqcxyApAxytjMMUBmAd9R+/zIOudnzRzs8Wd9OeEBVXzeus0npNobGfnOq
 vB5H/UmILmDQz5kdGZ3aA/g/8DobzTavbe+67+h88j2GXYPmS63jw9c9ULNVWwFW8bEFFuGL0nz
 rckiO0Ns8ZGziWDyE6kq76J2jFvCTc0Fp7YMNuYi9XPj3n0kEtPgaF/rB0yt1ayAsNEx+ivZm07
 3qOwsmpx5klt+8uS/fwN37IhWxohp0r/OTotAHIGv6WbkGjKlOIjp9JGmel1Wj0XRdRtmaDBsnz
 gM5OZhMddV6uWi2TpjkGDuTSnDXc8l2hK68i8VIR9OsC8VBeg8tPWeddudZGLBCqTkQpZv6B9v5
 h2Yo/cEIhDlb8gECIgfkBhM4XGpeulQ3+7SHJ6QuD3GioUOh7fqkJfCkddhwgNGyVmXDAM+UhS/
 ioE2iePXUO/H2kHDLDA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21759d cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=S4aZKQHIhP_xWOeTRIcA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX6+RiHVOOHIOG
 fYHGBw3RTE1Ms1og1LvOCNLEMS4K6JaFafr9Mguca1o/GotBpMRJcI5/OyEOkMDHFFXj/V1piS8
 SoaK0dXbwL0sqoGeJLH7nUby/wuChB8=
X-Proofpoint-ORIG-GUID: t-0pUFbTWsyTQ0S1tjDuCj-K3IKDfXwA
X-Proofpoint-GUID: t-0pUFbTWsyTQ0S1tjDuCj-K3IKDfXwA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068

The XO clock is optional, but any error getting it is treated as its
absence, including -EPROBE_DEFER. If the clock provider probes after
the PHY, the PHY silently falls back to the configuration without the
external reference: the HS PHY switches to the core clock, the SS PHY
stops using the reference from the pads and fails to initialize.

Use devm_clk_get_optional() and fail the probe on errors.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index e90a1383d435..f3a0999f6f6b 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -517,11 +517,10 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 
 	clk_set_rate(phy_dwc3->ref_clk, data->clk_rate);
 
-	phy_dwc3->xo_clk = devm_clk_get(phy_dwc3->dev, "xo");
-	if (IS_ERR(phy_dwc3->xo_clk)) {
-		dev_dbg(phy_dwc3->dev, "cannot get TCXO clock\n");
-		phy_dwc3->xo_clk = NULL;
-	}
+	phy_dwc3->xo_clk = devm_clk_get_optional(phy_dwc3->dev, "xo");
+	if (IS_ERR(phy_dwc3->xo_clk))
+		return dev_err_probe(phy_dwc3->dev, PTR_ERR(phy_dwc3->xo_clk),
+				     "cannot get TCXO clock\n");
 
 	/* Parse device node to probe HSIO settings */
 	if (device_property_read_u32(&pdev->dev, "qcom,rx-eq",

-- 
2.47.3

