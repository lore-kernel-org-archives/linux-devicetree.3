Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404876;
	b=sgID1teXvRBbH8ChRnH14pTTM7ypoKPzMNRMUPpsf6nxyjqdklyNuQsCfurfWbjKskSX
	 dHQsdI5DTVntgiu6kxWkgeGq4yPkf+CKS9PHrMczxJ1COR02OwvnrDvhkXIIlXH6PXVQq
	 wPJ/Ni/2p39YY/c3zjfaticgPe0hwjAThSgQ+zvmoTHag4rl714jVsb7GXAECW/MsLv9q
	 alvQyD/jdAnpkfcwzbijzOivftMWiUmzGNeErri3WFff0/EMCcnNiv/1Z7ZEvomhpjGrC
	 JDLTRwK8oZsxMLBPuqFqnKlpJVg5G148bIOpSoomrf8hOGUWP3QhIKofNjbUIO8Prng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404876;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=us/qrqQRLAJgV7KvvAe6Yx7s3/hxGDF0ThxS7eXbu38=;
	b=QiIEgnsMxRhozE1ZN/1WweNbbR7AvUZTTKdYCP1O9LhDm2+KVkFzRiUteQlGUx3b8wqM
	 4B26uFW6jE8ztaqD8aRMTDbynCh/buqTLXOKm4yz76pXITqljEyMYR3QF6Q2aCDrYRVwa
	 EV5lr/wzKTfQyABj6ATCm9LpdHSunmZUzpzZvG2wGNLpEWpNLYfw9nbdK/Z2jHuCAkrpY
	 x0i9J+GrSP2fplrzEX5ylvK3WeveDW79fs9N2wSGOcvLX36tkh0Sx/Qi+vh+mPO0OED9T
	 u78x3CyxzI9QDAqCRcnW2RK3jl/zqyHbljCU5LPjyIPYRRQgdCzs/qV+n44P5vx1rng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N9AhZpCo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="i/6eVmJ1";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A11606A327
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60A11606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N9AhZpCo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i/6eVmJ1
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bTp11573751
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:07:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	us/qrqQRLAJgV7KvvAe6Yx7s3/hxGDF0ThxS7eXbu38=; b=N9AhZpCooyQKgC8Y
	83b5Q3Fl5LaIS7ok6sONPxK/4cMVHWLcGEa/cHSdcVG4d8V3c9xPF5s94KY+e6ja
	u94qyO6c8hJyjaI7isjeQc++shqG/QqVgXyN7f72R/tCidZofx4vfi7xRBZdLGB2
	kBcOwGNGSHPzHgotzzwYXVLvExmO11BCMr4VEUpqfptURnkohfD/yCep3fooaIK3
	kQDL4zguXBBzPsUK8c8fA4/v34XEQ80m/MfzKGESt7eU8kowavZ1kzKTNFvpoxvT
	Oy6TxC0VI/LmpSm83fa5febGuw31+LO0xboHCXIR2HJGPKiTd5TwIIcylFePG4Ev
	iyV4fg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8uebu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:07:55 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso2280404eec.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797404874; x=1798009674; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=us/qrqQRLAJgV7KvvAe6Yx7s3/hxGDF0ThxS7eXbu38=;
        b=i/6eVmJ1q88UXLC8SDJJVzPbmaMy3WzAD4/vZB+k5uJr/bXt9Tt3NmUOmLQmKBXtj+
         ASHEpIsmGzQc/45UZoVQBIm/gSq0GCb1TO5+r3V2dM8E3T43J9SaKSvZZS0KkZZVPiPz
         YjEqoxxB7IqY4Sja+sQqSwlByLycWm7WZz0tl5q2ve7XVezBjWYCOoVsHcaNC8voWoap
         X/1byAoxLYQWf2JZCmFGMTN7J6FZnePVbEFR479jTxYpg6RcJrUBxEHxRwBR4yPJU2Ll
         mZwwA1MS5bD4Jip1ngRgISOwLhWUISKVFMEKvDIylyqyODVK9+05aqUAQyhMvx3xp7hD
         VU4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404874; x=1798009674;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=us/qrqQRLAJgV7KvvAe6Yx7s3/hxGDF0ThxS7eXbu38=;
        b=vzbzq1XDX4KbX5T2nz1/IGH8zjNVLjVQDMCsDzlJE45IGio+h43ym5KHTwt1NXWrXQ
         D0Z6GsZQNmhNqRVg+2Srsd3byeeJHxgEL+qOue5iwAp2dsfwJngRpIiRi7LpvZB0Jnh/
         wI7CQt3s/ekxsK1vdPB2Gq92WYW1uXMoOOBlJgv+gfkJaNLB8vOLQSDbXHlNkJvxwxS2
         4IOwhjktLC5sMP/vUiQ50OxJPOSCq0x6eT6ne99yaTortxKYB1XBcrZKWSEZOaQjV68T
         OOnikQeuH8WnCGyIWwIRdwt6TD7oFg/fo4PBvmYiE5i0/prx4wzbnW/zX2uEwVr9TqFT
         Pliw==
X-Forwarded-Encrypted: i=1; AL+hErFfo6wDbC42S7BB14LI0FrZRvB3xaLizsLN2fmdRtNTzh7jHdTYZL/VEMvSju61Nv3aPs7vasN9j7Bm@vger.kernel.org
X-Gm-Message-State: AB4q+uGvIJTYAnfvNQsTx9n5SCGzn9UkqquOd6tinm9ZkFA/mU1uClIC
	vaXJJah2zYOBX/Yldv61BOsSOI0XWPcQt2jo1DN9qxsGhv8ihyVeXZn1LwseoUuZAVIbj947pth
	M9APpOKxn30tuUR8jELsrcW6D6K+xcKGDpGq5d+GwS+ABpfSjWidhIGUcCWetwNtZ
X-Gm-Gg: AZFdTZeeTlJMqmK4Ev9d0SzHBLTOoKKt0KJL32V1tOaHUqlJUj8ob6Iefar9rE+oGl1
	7eQfuMV5cfKIm9aAhYgHzeW2hjPYDRtV2kuCgLrP+SXIL43r8RB0hA2Za3e364nccYnr1RZHb26
	Wb/wckioA+q5Gu+l6X+Rm00UL6WuSfw0PjBgfT5ZeVm66fJpO400mJ6hQJlrTjGAHo69s6JFe/Q
	ma+WMr6uz4pYVDJx8FrwHZkcaPe4eyu5ZnKflHczlnM3GHxDQQ1vsouzVJOfhRw+5ygzdhXqqem
	8mE+V3ymf2v+TYb880yeyhZJrfVSgIpIv2MQCeUzrU4lJHc5bu32o/MzE36W8Xr6/5HKlcaJ77u
	7YdYH8CT+vOwu0uX4r0xzdG0mJ9pxUhOBgbqrhpa9ACJDgax9mi88KTbYVlDuPCY1b+eLaoo9Hg
	r+3Wp34VLK/ffRBTuO1tf1mr8qflINtHvmJ8ND/fbvCkKpNbo=
X-Received: by 2002:a05:693c:8957:20b0:384:6487:b155 with SMTP id 5a478bee46e88-38a54449b47mr1872140eec.29.1797404874266;
        Tue, 15 Dec 2026 23:07:54 -0800 (PST)
X-Received: by 2002:a05:693c:8957:20b0:384:6487:b155 with SMTP id 5a478bee46e88-38a54449b47mr1872114eec.29.1797404873701;
        Tue, 15 Dec 2026 23:07:53 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5a05ec8dsm1948721eec.21.2026.12.15.23.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:07:53 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 23:07:46 -0800
Subject: [PATCH v2 1/2] dt-bindings: soc: qcom: eud: Add Glymur EUD
 compatible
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
Message-Id: <20261215-glymur-eud-support-v2-1-74c7dcad717c@oss.qualcomm.com>
References: <20261215-glymur-eud-support-v2-0-74c7dcad717c@oss.qualcomm.com>
In-Reply-To: <20261215-glymur-eud-support-v2-0-74c7dcad717c@oss.qualcomm.com>
To: Souradeep Chowdhury <quic_schowdhu@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797404871; l=1269;
 i=gopikrishna.garmidi@oss.qualcomm.com; s=20260102;
 h=from:subject:message-id; bh=KVTdoZNQh1TXpeZ5F39PFuzK36okt8oVNP4yEZxaDiE=;
 b=7wkBailZKtwcAFqTverdm+PQGOUMDQmp9/iHwq01Ku+cQqmzcvNc/m75rRRStk38Cr+DEVkzT
 761zyBqWmzvAZf0EuCuY0Y19KcVaVEhMCjNe6Jh7S9IXRkE6/QwlUtO
X-Developer-Key: i=gopikrishna.garmidi@oss.qualcomm.com; a=ed25519;
 pk=TkSjNEhrfsj90i3wkABTZtAjLNr2cfYsujaTvyOIDsE=
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b2238cb cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=EDrkNSEAosLTjyyg7ucA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: ukId8QHXyBVsu8ypna7B6wVRZYpves2x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfX3uUBGmiH1L/9
 4QN9TeVaXvAUVt/ah9fxY7D55WpuEG5yCdiQlOkp6vgszEOe3EOxexOGTCT/hYUoUmnvu6YL0ft
 XbcerMoJYUe66n1KTv5GnPinUAXgrTA=
X-Proofpoint-ORIG-GUID: ukId8QHXyBVsu8ypna7B6wVRZYpves2x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfX8j4DubK1aAMs
 t79pHdaKvcqmeQ+krhNiOsvzrbSTvfps4J4UXnesn3GTnOYPDQE0W8ld7WtBxQucd4hC55mciXf
 GBFLAGByUHQVqM9j+iMvaBTTx+Yl7POvOm2QitMmf8iFPtCjwPCN4cWtSnvL38Q4t+y0Kpx+OL/
 2AwZf6LoHCkmbR0n1ChVYX3AzIcgOChLNXsoQfGcmjlvlu4dxJh7GiNaY01vdWYagt8BIOKNQbM
 TjFEkxIW5a5JFD/J/K066+KsQ7bLh0zxWr/05TpS4/hhaYF1UDa8Gy3/jYfJJAavwRJ1KlwHB6b
 ImPRJaKca/OnMHBYJH0iPUBYxZNywW6mMqlaEmfDF2NSdx9NvCdYJDs3WrmHQmUbbjSmzSLHW0n
 YDuq8eOQrIKmyoZ7rdO9p3rgcRH8N440WSxJebK3NHOKRDYqwlzqf2kYR3HtaRwydkT3Sorb3Qs
 UB2buy5ZW+o6BmoKuRA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160028

Glymur has an Embedded USB Debugger connected to the primary USB high-speed
UTMI path. Add the qcom,glymur-eud compatible and require eud-path@0 for
Glymur.

Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
index 03de2a542478..81c6d5edf9fb 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
@@ -17,6 +17,7 @@ properties:
   compatible:
     items:
       - enum:
+          - qcom,glymur-eud
           - qcom,qcm2290-eud
           - qcom,sc7280-eud
           - qcom,sm8350-eud
@@ -112,6 +113,20 @@ required:
   - reg
 
 allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,glymur-eud
+    then:
+      required:
+        - eud-path@0
+        - '#address-cells'
+        - '#size-cells'
+      properties:
+        ports: false
+        eud-path@1: false
+
   - if:
       properties:
         compatible:

-- 
2.34.1

