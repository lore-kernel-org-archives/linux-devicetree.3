Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018702;
	b=wgU9ktdbgIan6/4vcxqfAZ8w6dYVHCLDstctwfamEcr+tsrgtnyxfoUP0HHztH7J6FZw
	 w3RcMJ2CYKsDlSGkALwn7NDCGWQWiBkyP3f99OaIHwTCdpJdZsm5kZDa1Xv4jjOkdohuC
	 z/jcDFSnzZklno/rkB7TuBq/wPAtUoJigN2BL1TuglsN6hgo5uUHHUwLPOopICj5k7hIG
	 swIelwsGjX3i/uSCXgVKkGd6I41nIb6uCVpva/D3dcssWuZZcqGjXAYExwyiIqC0HamOq
	 irrqowx+wTj5bm/NVyFu+T2TGoVOqd69IRNsgBzue38FMP/Ou4/KBDn7kpyBfNXX8Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018702;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C22Vc4CXH9yHV2yTucTrb27aUauIuv2ESpuIOzx6Dd4=;
	b=aY0nMaBkdMf2J1DTo9Fv+lHdD/VqmqTbm/lw6ugGSfqhySoyfIS8XqZsXPSKE/QGy7TW
	 mbxSWW5j7If8bNeMtIlhTQ4Pwum/Gt16U0B1YZ7Bp8Emni2q/NlKBeLx62AO0QTR7oybG
	 1xI5Ec+6IAIVy1WVazMPHGCT7rNr3Rb59XjAWCwJmGmW06JFO8WWrOcX7mAuw3e6XNABb
	 g1F3dLTVtHVr+GBcQTqigOjtaH6t1at55OE0r85EROjFMO3NDJnv2igynF/BrsEm4Veli
	 03ldjX1kFRTMtGZftFliiszFTTJW43NkjE84uv7+M1IKf+47Wa1pfGp46Q+SknIq5Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cd9FEkTo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MLGSeIRI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746CB606A690
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 09:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 746CB606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cd9FEkTo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MLGSeIRI
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pCRG1019771
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 09:38:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=C22Vc4CXH9y
	HV2yTucTrb27aUauIuv2ESpuIOzx6Dd4=; b=Cd9FEkToDuN4LUpcDeEDUKL/iX0
	OusjM6602EoI818MNZ+QNKEeQ3WuYlL2Ojar5eme+PKLbbVHXINmHe/0E6Gd9+ET
	JozEgNb/EbfxHOVkom7/150XkY3OuhBSrie7iUCwi3mhiiN66l/Z4qmrMamwFzg9
	m3B9yrO2cKUstsznWb29k6hO/XWF47CCFf6xIOHXq+KfO2iAxKq/1abrDWdngAMz
	Xm6YbGPzGFEeu3ABrKJaXk/GvuOG5QrBZxnlqaSMlV0ZJ4dTBVuGto+6/0vR6Gt+
	K6SSbTyFc5CyJNHF3aSzXoqfXPm5LLtSsgxwAvMc3AMeXQGw+2TiXLC0xRQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1rq6d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 09:38:21 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38d06971444so1011858eec.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 01:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798018700; x=1798623500; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C22Vc4CXH9yHV2yTucTrb27aUauIuv2ESpuIOzx6Dd4=;
        b=MLGSeIRItYUm8yBRE9mR7n6w8DkACYUXlGmnvR7BMW93G1JAD90JcB9zTsXxFThUDw
         m67XSZj/K4IQokvxKzxgRkOmkPy4mnANSJ5BKaLzM5oRaIzh9Z0RdBzUf5cjwiW5coaT
         Yb1XNdmM8BHUrnoK3i0q3Vvsr0XxJW7LrZn+vQ3on5bWpoUcRPtfutgovj7ClhUifmwU
         6zNIHjMujW523nArOQJV9832JQTuBFRaJgQtDfVEpOzo1brJSrMLh38GQQn4mUFSjC2b
         ZQs1pSHc/UlLUHzNRphLAXF6tOLf6bIialFfZCrbbA+BWBVy3kzlAbCyxuCg5tC2FwYK
         c5Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018700; x=1798623500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C22Vc4CXH9yHV2yTucTrb27aUauIuv2ESpuIOzx6Dd4=;
        b=UtogtQLgvtxRDgzU5m852pk+Zn/Sc20vfBy1LV3bhslTsweWL7rw0aKPL7/UOgQzZ5
         pVl+4qR/zfNqpYnfNqW6n07pMjHhIit2n1ZiGEnGoCB0YhcEoQWGfHqDPw1oRADmJi/R
         zojQkdrO1tYojpWqR01frgMovUjxQI7HwUNlBb5Vac5lhU17+KvMKk5rixCZ0OqYDg2t
         26U5+0FLj+OvS9bGWrZ7LXR2a6+tm2Uf9YwoDMX8QPPg26O8KW1a1ZAUNxS4MqDrEhDO
         TgDZQQUOr6lz3jFBJohV//iJWMKM9SVdYHeWlxmS2ykEpA93istZJAlt3ccNEjcPDCfS
         f7Dw==
X-Forwarded-Encrypted: i=1; AL+hErGz4RCAT5uFD1jCWmeK0O1Sk8vYleO31OkyvLfDPizueWUQqViEui4pX4sr3QSpUAW6IvXZMECcxqPp@vger.kernel.org
X-Gm-Message-State: AB4q+uFX7JyWdvZoASDtjoHQsChc6WCPiLoe9kNCIwmFGDA7TvZ6Ntme
	SE1jovu43MHZQbnH/sh//wOTQbQ33GB26cDQS1F2y55gEO6x73VCOETM8QwEdOcHq4xuc/rd/Z0
	tPcXHsuPAqEVTlrJT9CIPssbzDlfU+wq7WBkUv7xmGcFQDjRWgVoPMYIRBWYQgpPT
X-Gm-Gg: AZFdTZcoSG12xzYSffa8ufr/+TliJv/5W/TKazQeSYL0hLoDh0lbtVFIFzPxTF1Kwvl
	QU4XlJScnY2u82mC1q78x/Nc6lgM6DlqrVjb+fIeseLWtVyW90jP+hvVeNj7zIZeZbhtRNSLpe8
	UonrfKSFXj8xpys4AK+K/KFybkvyzxEThab7v5FQ5+noC5I4uDEgqk3+CwSMY4lc2WJ1l9Qrk2/
	sXFCH+/OCSgOasg1erlvTTDO6WuhJVc/qK+qRzDGvZYlHD5ukieU/OJy7wx5r6lT9a7fxIlJx2W
	0pcbrFJhEidhbz/qgpzmu+m48UjQ/KQBHJTW3CkUXKs1rTCFoal72ZOYNM5LWGTQ9cR6A7IJ8hZ
	7O91cKI5Jt8Oxov/XmcWZKBgJN2PtMPLe+EB05K/gTgVKQ0hU436JmwcJUPXPRio160uAy+kycO
	5fqcs1byj7B/mj8pzDg5FFHMFwWBuJDp0GUPNfxq2XiuA=
X-Received: by 2002:a05:7300:f692:b0:38a:cc6b:bbbe with SMTP id 5a478bee46e88-38b2788a73emr7003972eec.18.1798018700249;
        Wed, 23 Dec 2026 01:38:20 -0800 (PST)
X-Received: by 2002:a05:7300:f692:b0:38a:cc6b:bbbe with SMTP id 5a478bee46e88-38b2788a73emr7003945eec.18.1798018699739;
        Wed, 23 Dec 2026 01:38:19 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm2902617eec.8.2026.12.23.01.38.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:38:19 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v2 2/3] arm64: dts: qcom: nord-ride-embedded: Enable Ethernet
Date: Wed, 23 Dec 2026 17:37:41 +0800
Message-ID: <20261223093742.1029267-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093742.1029267-1-shengchao.guo@oss.qualcomm.com>
References: <20261223093742.1029267-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: DfISYxfOJUfot1bbJzqL4649QWVAXf-l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX+eAFXlKLvGZr
 ryy/Vd0j3QCWsAzaAIubrmH18n6f5h+vtXAnpYiDKO+Jf0QGjkwHhbeUX1nK5eDqkYJGDWRqgEl
 9uFsZ7MwK//OmygBY/n6Vi1bIyUontM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX4vOLqqzL/ABT
 LUbzZS206E5m98uwMn1M8rKKNqoE65Tjv5acBMXP5X8AATho0f4L0qb3Yj/rgy4B7c4k4ywSs1i
 kF3I+Dzo2Zgqf8GkMXCUjUQRpW7oh9QpeGmEHhPLd1sZPYHlvAsxUvuZ6hqyD19yqE3y47H6IZK
 yPGgwTky7Aur29m2EEWuSJRXlPgivK6nSY1TWTIi7jJJEMU2rsEUQI3Xvd4lLEO2kQfsSWeJe3k
 xb4P+MA1p3Rjs3voki9JxZ68Xz9wEpz+ctCEO/GokMD9ZxaQwSSEw3rgTSV4jsiaZyFkUFaC2mx
 B3anupS06Lk84VmdQviIcAALKRkK34YxUxQjXdZYoKgxoVF7EaC0S5I7jWt4vK1zkuNE4x7cmrw
 O6Kdfm9Kn5LR1leArnkyir8owh7SPkl1BUnXxOhfHN10cCE1zghdBazHwFchrkwBXBeiEDkc+ki
 QJ83Wve3DoyNkBHqgDQ==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2b968d cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=dm0kK4V7rhJzIJsTRj8A:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: DfISYxfOJUfot1bbJzqL4649QWVAXf-l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230036

From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Enable both Ethernet ports on Nord Ride in fixed-link USXGMII 10-Gbps
mode for connection to the onboard firmware driven Ethernet switch.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 .../boot/dts/qcom/nord-ride-embedded.dts      | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
index cc1c39a1680a..e4a41c5d29b1 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
@@ -778,6 +778,28 @@ dai@196 {
 	};
 };
 
+&ethernet0 {
+	phy-mode = "usxgmii";
+
+	status = "okay";
+
+	fixed-link {
+		speed = <10000>;
+		full-duplex;
+	};
+};
+
+&ethernet1 {
+	phy-mode = "usxgmii";
+
+	status = "okay";
+
+	fixed-link {
+		speed = <10000>;
+		full-duplex;
+	};
+};
+
 &qupv3_0 {
 	firmware-name = "qcom/nord/qupv3fw.elf";
 
@@ -831,6 +853,20 @@ &remoteproc_cdsp3 {
 	status = "okay";
 };
 
+&serdes0 {
+	vdda-0p9-supply = <&vreg_l1h_0p9>;
+	vdda-1p2-supply = <&vreg_l2h_1p2>;
+
+	status = "okay";
+};
+
+&serdes1 {
+	vdda-0p9-supply = <&vreg_l1h_0p9>;
+	vdda-1p2-supply = <&vreg_l2h_1p2>;
+
+	status = "okay";
+};
+
 &uart15 {
 	status = "okay";
 };
-- 
2.43.0

