Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263030;
	b=FRf3QTh2toyDg7+6/iuX9nv97j+CFV5tZni+xK3EMzY5mNpvbTd8L4mP0Sm26/iDaqML
	 EL1oobS4+vjMCIx1Wy7h2mra8ykqtCKcu0c8Z7TeljveW9Eh8DMPOcq60HX/zWRTkywXk
	 ZlBcjMZuDSipJk6gvgDqlIzYTegQIUOJkv0iTAybhxanLVxYkYAOiHG983vMHv6//VU2t
	 mcKvsgVjXQq63Vkpy+DzZRh5bJkz9Dst/wbPRxp0cBhhwARZhdglg4/QqNb76BBVMfzfn
	 7LDXUSPbg2bK67zhzZPJ8xTaQY6OpGLZ+B9YY9o726vHO85J5O+YAZ0Hc3+Sbp57Ejg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263030;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=falBSmAXMAgp2b+BQY1I5R0qLtZcN/u7+Z4Dv8uzdjs=;
	b=OcjpKJGP1QsWpkQLwJJOO8IL5fpzi32Vx+LPKN4Ut2o3dn9IwED0FZALeOs2L7Al9pwX
	 9xv9vNdzlZyQgKnFf2H09aOH3yn9CsGDuNSFwvyJKtjmGILbYwTTn6PeSU+J83zVa3EHl
	 m/4ALIB238je7ZnBr0txGf9fV6oIDsz6wYbbe8e2gluY4WnWescPQa/l3mrgsATuN59dV
	 a7tZYpm3//j7fOqT9Jdc5g0VGFP9VtjdPcV88+XVMS+PV1JWaEY+MmL/aJYxLHAYQv48y
	 S9U9IDfC9X6SRgxoZwR7VT/07UWwr6yPpmXvoW4MD9zIKP3Zerp0j1Ft1eL10+X11ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VJ/0EMvE";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dii+LZ4N;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03AF0606A33A
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03AF0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VJ/0EMvE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dii+LZ4N
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjqsP1411773
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:43:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	falBSmAXMAgp2b+BQY1I5R0qLtZcN/u7+Z4Dv8uzdjs=; b=VJ/0EMvE2LAjbexx
	C7d8SbzEYG9IXsd/YobsnHdeliXoX3pZDFwT5eVoKOtKnHeih3Kb9bCN6J8nP1Hc
	RbNIAUdGp4gWe8N3+pIX7vdjfn6PakkB49kwqhiI4XwCaN0knodvsmYBdrQHH0rW
	rTCKt80CJJDKdtQnCzlPSz42DhRnLjKRzdetG0aXS/XFDp76hdbHYFwe7bGVOVpG
	UJAPwIkVcybJqVowXDBPxwPIzJxYCusegJrf76wURn7zBRR3wx/Ku48vP8qT5NJC
	t1vioSscqglUzMHuDBUz5Hz2dbytBM2GaBlNw+UBk5szzi2X0umDjEN5og6yflm6
	pzhjNg==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gs22u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:43:49 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a137ae0ae2so2583108241.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797263028; x=1797867828; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=falBSmAXMAgp2b+BQY1I5R0qLtZcN/u7+Z4Dv8uzdjs=;
        b=dii+LZ4NOIr/KlfBr9ZzXyq+S3W0GGgcad8D+vRejsf4dmj1yVvXp6KvGc5a8Om4es
         zS3HMixIxfyh5ob4IkS4TJvBKNwcE+QqAO1FiiHroTKWb2OwM+zvss+XODGYC0XuJS2a
         5LwO+4s4vXx9P0Wl9TAESTpmESSwKHsbIrl/KHcqp+QBHaTVM18GllHoezZGETfuyzyS
         R/llvpKP9AGffEbEOx//0GMsuDhrKdXOBlx/8ug4kvNG0ZCqfN+eWwu8pK8Ni5BN5sMY
         HY/K3U+46yxupmDoyM7XGgOwcZtYDVzKVZcINd6GE8+xRKuJixafneNZCXhZkh5/H1c2
         6Vww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263028; x=1797867828;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=falBSmAXMAgp2b+BQY1I5R0qLtZcN/u7+Z4Dv8uzdjs=;
        b=vnCCkjyG5j9svnJ81ebFWG/ORrmbnwDFqmDDN3w6TffN/de6jFMIgfVF3S1OwAMpJ3
         PQTcT6xGyTysqhZpv6Hce4V39ZtZCn2nzDLC/Hum1Sy8m84e7yo1qWOgJD0uI0wLBTYv
         aoSvzs41FAAFJ4oSwx6AcEF2eRoU77UhgT6HANthHscPU/z+tC2K8jejDnrZPIvPFxjJ
         /nRZwKixo4TQJgvSOXomQX3mW7qXq0PQedCiCx99MyZ+sCnayEZ+2JeejgL2hdIc6qzP
         vPv8PTXdxFWBmwYkfw6/mrw5KcayPBRbQSNg1PMcQfzUaBBJyPZZzxmhENSUcwQPD7jH
         fHzA==
X-Forwarded-Encrypted: i=1; AL+hErEeOcN3dNeCmOfgmlljwL62i5lNb4yBYmBivblESoYNWaKdB+dW/Keaby0MEb6sGvo+rZ2qj1Tn10H1@vger.kernel.org
X-Gm-Message-State: AB4q+uFHE/kdFqT25LYZxmh46zh2FweZOVhvEBG72sp7YLBDlwu9U9s6
	AOQnyL4Q9JAgauvnKwLirNJ2MCj/s4tgd1KDQQTtaR591Bm3X+/ndcXHypdjHHlfGgU2DllkX8j
	h5MsNDX1fMotXCnQ7bkI922R49huIOZS3UGQOzF7hAWlU/jfVm1XL0Sk6hdILrX0b
X-Gm-Gg: AZFdTZfprsGjwMRg11Xd1Z2VDLT5xOzFWM0CvIH/EeCjjGx+V4VBMUVc46HwyiILhpO
	UH6//iifbSQLYpQyAi/xDJ/Q/Xk67N0yBh4Xh5KlGm2fPjP2mbdbpRN6uSdQZx6S+dwSRkw9MJ8
	DGy6Yl/ftwXf4GZ1gCs+f5hyMABRceUIKeUUDouQT6fsKPSdIjEXWzyCDgFC2XX4Q0rftLtdoyw
	v0DPuU0NIzvdCqzQLGgwClaumT13Jvx+WXrNQOc2E0754NN+XfUySuACTMX/xV9m5Az1fGI7qZN
	lKn+wp2BfOZb/PyTVeVG8awXg9+7NBjHsDKpSDmzz5F5nygTlILQrHgqXjfqu9HnbqaMlGjqHWE
	+PnHbCsmhj07eecQCVeuxkpSYmLF7nQ3vQQm7hC5VBWRB11Zd7nnHk/foRrweaamC8ar+VrffsS
	VDq5bMeea0ZUHpEOZ9m7GEcB+s7+GGcg2CPl2O9fiNzpOyvy21EUH41B4bGGqD0HC/hBN4Bu9gG
	g==
X-Received: by 2002:a05:6102:8098:b0:7a6:85d6:84c3 with SMTP id ada2fe7eead31-7db8dc56eb3mr3478858137.3.1797263028148;
        Mon, 14 Dec 2026 07:43:48 -0800 (PST)
X-Received: by 2002:a05:6102:8098:b0:7a6:85d6:84c3 with SMTP id ada2fe7eead31-7db8dc56eb3mr3478843137.3.1797263027697;
        Mon, 14 Dec 2026 07:43:47 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cbc9sm10801479f8f.37.2026.12.14.07.43.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:43:46 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:43:40 +0100
Subject: [PATCH 2/2] dt-bindings: usb: qcom,snps-dwc3: document the Seca
 DWC3 controller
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
Message-Id: <20261214-seca-usb-v1-2-f96855d06256@oss.qualcomm.com>
References: <20261214-seca-usb-v1-0-f96855d06256@oss.qualcomm.com>
In-Reply-To: <20261214-seca-usb-v1-0-f96855d06256@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Wayne Chang <waynec@nvidia.com>,
        Akash Kumar <akash.kumar@oss.qualcomm.com>,
        Wesley Cheng <quic_wcheng@quicinc.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1440;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=DPU80/DciFup0KKvW4IevC+CdlQdQTiwCxKF20we9b8=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA6tRvObfS0aJihukByc6GgckS4gP1pfZyrNs
 8jrk2H+1NqJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAOrQAKCRAFnS7L/zaE
 w0pGD/9+5K6JTDcR1sKvefwpFbGMQj8YySBY5oijDA7kJUptuCsiPrxFrAJYygsyOHMRGRkVZae
 Lnl7IL+R8TXwH2EvXa/RV5lmmdm4FZ/+debAvrdBEtdBwKjwEvzZ+fGlgWPqLH7RGaIaOR6nijk
 lyFs0C1j/pmVl9dhAoeigpVw+pnd43GbrykZoevXdHVZvDa+U3wIl3oqSP5NU8/1S52ZBx8ZgRt
 W52KwsJx42tMi8JPvKCKvthfSuFH3Lu1z6g43Lm1gEIFTwOaHUj6PqW3iiNlxq2PDQmzCLTLmm0
 64mM+LkWxqnjjRYDuxWbVwbiP6FDCv+344yzDYBFSg8xq3bG7ccbewR1FB6cun4nLxMfUthGOZo
 6Ztdx0o2QbyK/xUV7MyoNv0vl3i1QaniXGicW2SX1uCO/A6SYpA3zgfVQoZ/b5QCUDICtpYDLbH
 a+q/5EPq7q3GE15sUjB2cA9CM6Ltc3zhvAOsQ5KXKzsUeXD0384IUF+75R3tyqh+2vGUiz10TL5
 UujSpODVV5vjMLvw8qm86OIDM0Y6Y7KUi3Jto9LZDbxw2x8byUA5Y5AHzd4bq+tnHp4cLXlq4qh
 3St3hIb4dR86selc7BYqw+YK6ygOhAZFggeyN5eNF1tV7tb0XwskeMul1BN07lzOINQBsUjvRJ4
 Zh0MlKdXP9F9oNQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX/ZEbl6seuCJL
 m2WTXEF281jtYZCkoSRDnGC7X6+3ONX8geRIPAUylO6Hg4OJZRs3M+PdAaLsGW76aIineHesxjS
 Czc/c1eYTjFo//6KYK1TfdVJMMmcPPFu27apeOg4ycOVg1bOZKJk3WaSrp+5iuSDKOUi80G7wfQ
 rHO/zI6XBiUbqe6X9YHdnKbTfzeq7gzK0x/fdjIUoSDZ1Fp5FrHQcYJEDKtN1ALwSwNpAcbw9J7
 sAZEMZRhz1lEsxtTT8EoQ2Mt1yNxaMpMDuIy7+eiSVafraEHkl9nNCh0rQAScfH94+/4oLv6Wgq
 Jk3T9UBx83WzRmPCBUd3SQeNnpopFUdoNoVOQcWOW7H+eFiEmvJJyaDwkyymB4dA9GewyOe4VHs
 bctepfNxousrc5jzMdaeIbL6aVbKfkRX5IHYCvTkPONV7K/lktPkS9Lol6dyMCSVhGHdh6O/Re7
 N2rTQTAoMaPcHUlxCtw==
X-Proofpoint-GUID: RRsWwYg5a4SU_9ZSdFJL0g1GlDxOJDzI
X-Proofpoint-ORIG-GUID: RRsWwYg5a4SU_9ZSdFJL0g1GlDxOJDzI
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b200eb5 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=icNAK8_sYGy6pKULCqkA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX/RVF4J+e+9oI
 BuSbMK+SaUsATDPWUz/K8Z0XS2qN9cdywf2BB73gIqiFfp/5jWy95CZYpiujbiq9+oYut+04jjp
 /lNEikc7T/4cW2jWXi8Bc9V4bO8kkHQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140062

Document the DWC3 USB controller on Qualcomm Seca. It's compatible with
the one on Nord.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
index dcc60562c58548d2bdc5761d804abb41c7fe240c..895c409d65d3ba73c84d84e865491cb001cdf591 100644
--- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
@@ -66,6 +66,7 @@ properties:
           - qcom,sdx55-dwc3
           - qcom,sdx65-dwc3
           - qcom,sdx75-dwc3
+          - qcom,seca-dwc3
           - qcom,shikra-dwc3
           - qcom,sm4250-dwc3
           - qcom,sm6115-dwc3
@@ -372,6 +373,7 @@ allOf:
               - qcom,sar2130p-dwc3
               - qcom,sc8180x-dwc3
               - qcom,sc8180x-dwc3-mp
+              - qcom,seca-dwc3
               - qcom,sm4250-dwc3
               - qcom,sm6115-dwc3
               - qcom,sm6125-dwc3
@@ -592,6 +594,7 @@ allOf:
               - qcom,sdx55-dwc3
               - qcom,sdx65-dwc3
               - qcom,sdx75-dwc3
+              - qcom,seca-dwc3
               - qcom,shikra-dwc3
               - qcom,sm6350-dwc3
               - qcom,sm6375-dwc3

-- 
2.47.3

