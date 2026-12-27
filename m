Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397678;
	b=GSf3I1mYcw2Fr6aof8gEjoFNtvEvBJ/qEliwhCK0W+lh0JGVrhz8cqoLbv2rBHrYr7jC
	 QzQ1YO3FWlm5K+YmUfdmOSnwPRUPLPYbYFcnej2TZKx/SBogGI5eEHtPznyoAWnQKk5El
	 3SF6s2JRuzU9/pWGHLUndNt/IqstqFhVSnL4xexTzErKwLu3AeO/vTMSJVtvnlBJ+XFQz
	 Zfks18LhQ1BQgY+wKKcXcMZYgyaElLn/ng3+SNLUhQAovaY3lmlE0BMlsbWXz2N2WQKhN
	 JyHGKRikuDDplHB0CInaLMkmMGpkm3zN2Zf8dSEnZV2xuiVGZNeBtIqfZ/PURSTqzUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397678;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vgdLBJ0EbStTp6pSJbK5UGr/XaUV3uKGMqeKoovfW9w=;
	b=1gg7zSSQeF7NtIOZOFlxya5W9EHHVErAW0WNJpMqAyMmNMa+AtX7ojc2qZsKPcwJc1OS
	 NsGzkaoj5YTQBoMR+jsXDhdPSSYD5VL+kZvVfPc96bvngxOr8RgSG+bWXEIJ1ec6v3QDy
	 kupvxKogJjJ9Q10SjeMj9IAJ9yNU1nbW3ZjER2xZn6JfUJ0A/sDpnd4Q1bnIYiJj8UfiY
	 qpsWMrNM55lDbbt9hKi8jzUXTjgtXUcmcWRnb+cHIz/fDd4RIi3jOx1VNZv/mB4Gm5ut1
	 y2YojFt57D8sM/s8esVC88+84sf2y76qAlkptlhP08fD/7dxY0cL2HTbxIBgM/SwI1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ahjaAq9B;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="h/DyiBFy";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14103606A689
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 18:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14103606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ahjaAq9B;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h/DyiBFy
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBmkhS952420
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 18:54:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vgdLBJ0EbStTp6pSJbK5UGr/XaUV3uKGMqeKoovfW9w=; b=ahjaAq9Bx7NYpESB
	utOQ9BMIOOp2AQSlpQ6YlPoMXj/endcmwl/zJG66Dv2naPkESQ9/5h7nm2F+sLQg
	W0fgtetqiMk6p39BRHSu9zhzZa0LbgEPkUv4BCFtyhomP9MyRA0kYIQa6vRyKvJ/
	ojIzPJLEHjtBbGvRh36bBOlS64pkj2h5JC3Bl6qVj+oh6CZCAI9+YRUwo/QVfvsJ
	Dj608/xTj57vdZz3+0vo4Lia8poQjbTzP8N4oBaeM6UtNLCbM2Nq3xpJttLLHUjR
	hjQTDQZ/vUeqTEup1DeM2Iv26l1I7z1Mz3AsSGKFJUF792v38eakmximqwX6hVsJ
	skUAOg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39fb3uy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 18:54:37 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b075c37beso1118138085a.1
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 10:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798397676; x=1799002476; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vgdLBJ0EbStTp6pSJbK5UGr/XaUV3uKGMqeKoovfW9w=;
        b=h/DyiBFyGYOluZQ04iVicQCVNOGSKj97Bnso+NeMR+PbrlsGJO6pbOHN5Zdkd9m66Q
         8EKwVs9ksmigV707QMySYaVEAVWeB7qEKxSLSCHB2ilJt02L04H+MvCwLBg6A+g5urMn
         x2nOpPpIpHJwMhPFDor5h0qRMuTJeRVErlCu3YkDBDplv+1W7GsL0geTm+tPHqWHha63
         tMz1uqJ/UwXVzWdOETraBcdfiu5pHCcnfVRe8IVmAeeEPBRAjDSh29LrAycczinv/CTg
         NKDrVXP943u2wunnTwmoSvnhQ5nD0uzJ3ydxotkRas4JHzYFrWGv3g2axGSOf5WTIUAp
         jLSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397676; x=1799002476;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vgdLBJ0EbStTp6pSJbK5UGr/XaUV3uKGMqeKoovfW9w=;
        b=ql+DIflvL+XGlxag9HH6QipnZ6TVtVlRsQRmWYrzeR8BChYw2TaaP0KI7DZtffGGCo
         l8VKBUdA8ocSHq6bvw/XTtHoQzc3V10P3pgO7YEO6M2eI0i1eijXFrGTfKbbN7JpSoma
         rpIPaJZ391wvdXLinjZ+BUMo0Kw1nDCnRmVJWkRx4R7tmU9z3AYZrXstzk3KcmzsJlcL
         AP1Q9t0b1MJIYx60A4b8ttNLRnTDt0sOGoZsk+0kqVaO+P/JhUXKZt+wtK3m0soFzSm4
         7ZPQOrBlMDnFNN5h5TTizUaSSVw/70bL7Kq/RWy03Non2SJxMFbWZpi/SSoSg0Ma1z9t
         QTNg==
X-Forwarded-Encrypted: i=1; AL+hErHbCq7TrwuN5XMpEWPKwie7AYKsC4eTN0ai63WtLD4Tt587PgiUtEkbVdQpkKALdKC6Q3+TwK6apha6@vger.kernel.org
X-Gm-Message-State: AB4q+uFbQz5xHSidpm+VyRlGK8/y4Kvcy0Ez85QhWx6+XuGXgZ/o8rhJ
	1m9ai60PnNnjjPnenVUKCMUtPlzatFqJzIQLW//RIXu62jrc4p1DlSCWQrGcWclic2KM1VfBPVt
	9MJqJeg47wlUuPhlu7TntMx4AdtKuByaOgiqW5+UpK9ITZ580xczC0t11FDvvEzz9
X-Gm-Gg: AZFdTZdHVBNd9hNKhPSk+DBOtiGMkb/uQT7OTjiZYUMOFE/PrkTefVTgXWSDcJM2q4B
	KmM6UHrov7eaSsBpc9kzGaEjzhXuJC1UDdFJr7i1WkL05U/2ZjLK3b0GZrNBMKHh63yJkQMS0Kr
	8bPqOR9VJcxhu/+zcedEry87IFSIbGR4zrG/L72Li13AZToJ+e463eM70LmgPiokNE+QPojZzGH
	YQ1E665wfHx3rgvkuAqPZA8kqBKBWXy3kW+odmBsU6RKT6POtZMot34FZbN7jkj5AlGNFZ03k/m
	0sWnG5oPgnH6cHDUNn17kQc5m0ZvsM5qRX1tUMw898kjDzaHIa2zYvlcYMtbZqOHt1kcrHPU6y0
	mNzTr0q1+6c0pg4bARK8fl7BReayS6tEuS01bEPi1MUVMujy5miB1vAXnB4mBwtJxAfcOT4umPy
	EaI0V9R5uzZEdCiWUwgDbPr8unGGfaOrw2aA8vxi2VxG2/VbHc5PwuIUNdnz92aZfBqtg01cUE
X-Received: by 2002:a05:620a:44c8:b0:946:1219:89ee with SMTP id af79cd13be357-9562c8bc960mr3242188285a.45.1798397676500;
        Sun, 27 Dec 2026 10:54:36 -0800 (PST)
X-Received: by 2002:a05:620a:44c8:b0:946:1219:89ee with SMTP id af79cd13be357-9562c8bc960mr3242186485a.45.1798397676078;
        Sun, 27 Dec 2026 10:54:36 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm61430941fa.16.2026.12.27.10.54.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:54:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 20:54:04 +0200
Subject: [PATCH v3 3/5] dt-bindings: bluetooth: qcom,wcn6855-bt: document
 WCN6851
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
Message-Id: <20261227-sm8350-wifi-v3-3-855d557c8922@oss.qualcomm.com>
References: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
In-Reply-To: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        devicetree@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        Demeter Barna <me@fromdisposition.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1158;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=PUZXTxzHbTabsE4dNNp05cz71cy2QmWQQZJQ2IaC2uE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMV7Ur4+19zN3U8ITDW34EPnkQezj2aj2tRdkP
 O/Y5Q2oEwOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFe1AAKCRCLPIo+Aiko
 1aNeB/0QfL83nYdbF9LRSRNEBHPB40ii7eZaP9ONcJ1JfTBrZ/HzoRiR0sAbslIv9o/MhclVSlY
 /ryDlFBf3WWE/4v1H7JmzB+zQBteKNmf4YDlx54jQM5YN/D3mbtCyOko0CrAOjdMCCrEplQIZ7i
 qOMOLMHt/Yi5qIkkwwlyrOrXQuRt7JakJui2yEE7c3+ChrkILjv/1oe38fzb3Y+skI8ogaQMtkz
 339tzI781dmlhmXcuGb1toDljWMbO/3celsVNglt0u1QAjTKGTNmUrL1s/QYttn7EFrkf6pMlEo
 cuDpBw7WSCWpshU0tXDrEUShQkablZgJjxkNxMWTx2RsLWen
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: JE9NPgV-H7XpZtRvGpHQMatzp_UxGLxi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfXw7qe4yCuXEj3
 4QI4nbpD7QL7w1Kf0CZn3AnsYgmBy5Y/27J/gFzGeFF7PhjlQq4ChFNXu2yqX0msRHddSjcXLyQ
 iHMrEVwBTuAm46AzfhCBhCWTfb1Qp+OfINsLhclzz6pswjKWIwdfshLGWsVNT7w17HBTZn4orZz
 FhNnwme1lQJreXbQzv4K2aGbCS+yDuvrgOZuO2LAP5lyec1/1FcdaBE/gMOA4K3rPjh9IDHR17E
 bI0PhEJnEIAcGhodQxwBd0Yl9VoyAPWYGq8O3x0gM65FybJyR3Qf3xESu4wlvpbx1Y+lhAGEo1u
 KPtbp4dxf4LJELPVck6LgQwXirT4qPdqL9ZKASzgRw+y9VdUw6mjCIXGFIWGI0SyCwnXvgiH3UA
 WR71W02PRcxRgcMhz6Kw0wi+IGejEStyyqwU4NIHiwoUK+XIfCdJKvbafRNOrHN/bACuCkuaE7n
 DKlff6+9QY2Fexxj1+Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX2A0/OyGiyc2+
 vQvb6CVB0IMJNkBF4emP968qfLJLXxGdM4L8fx/RCPpLgKO3Pz4FH92aQIIxY1cqmG4WVq1O+Zg
 zg1AGftiZBBUVrKHZhzb+Bfw9+23EIM=
X-Proofpoint-ORIG-GUID: JE9NPgV-H7XpZtRvGpHQMatzp_UxGLxi
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b315eed cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=dvh2RpXz9-UaKh2pYLIA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270075

WCN6851 is an earlier version of WCN6855 WiFi/BT chip, compatible with
it. Add a device-specific compat string with the fallback to WCN6855
one.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/net/bluetooth/qcom,wcn6855-bt.yaml        | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn6855-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn6855-bt.yaml
index 0beda26ae8bb..ec766f40a042 100644
--- a/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn6855-bt.yaml
+++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn6855-bt.yaml
@@ -13,8 +13,12 @@ maintainers:
 
 properties:
   compatible:
-    enum:
-      - qcom,wcn6855-bt
+    oneOf:
+      - items:
+          - const: qcom,wcn6851-bt
+          - const: qcom,wcn6855-bt
+      - enum:
+          - qcom,wcn6855-bt
 
   enable-gpios:
     maxItems: 1

-- 
2.47.3

