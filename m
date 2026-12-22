Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953445;
	b=ffhS6lZ5Ng+BiZwh4rdS58yGTlQN3PycH/moWOnXSTajRfYG3+tWZEgNHl/5HpFce6Cm
	 RJkjmXNlLltHSQ7VGoGqV03BSHj6uDwV9Vag0fP7gjFuVanKozJbX/XZIL3j5bou2+eqh
	 lqn80XZ8tvDxdbvAuMns89JZzyUzlim7ay+d2BUkrcCVmMLcoD5eZC3LWoqdqL7Ezxoew
	 bLVD+RLW4S2exB+rd34LfpFogsKGkweA4hChhBpeUMaXgwKt9PY40JJ7VRNcS4KBVMQHi
	 go4u2xgUpVq+giO/eFviZcLf1JjT/HmGqSjTzvhTifLIJeJjr4ZYzogZiKhfpcglWjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953445;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1iCJli4tZnCn7IQ8xSHwyS7xFENtXC9kt71mYl+yJ7M=;
	b=BtDt0oqH3Lqa58gYwLAnV+jADdeLQV6orV3KP03HowleeA4hFSFaD32Vrp4VM+bbpw1Z
	 0gQlhiNIpfHjYjjcVQknzrmxDb+DmO37Q48m3CfPcBFjHvmTMc0G0wCWqUITaefdrKZ+X
	 BLIrIKCeDXwvWPDc+yxmjI3+0xST8Mm8qqhFgAQRyE4FOKMCCBV2JNXyN6cxyCFPEw4MY
	 YbJ3uPDiFY0tXJcToCw2hw3tIu9YEEKOinhM1D+V5RciMB8wteidBOj9/82gN+pnfSByH
	 2YiS5KCLRLywODhXDD25qaArxt3EncC+LXDqkUg0jQin5Kb0JGtPRc65fsnqk6WP8CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FLka3GKh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="E/M9ls8L";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FEB0606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FEB0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FLka3GKh;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E/M9ls8L
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELYXh2350658
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:30:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=1iCJli4tZnCn7IQ8xSHwyS
	7xFENtXC9kt71mYl+yJ7M=; b=FLka3GKhBv0KiMTSAj6Y66rx3y+lX2YwevhSmS
	kdERDOKQxibwFOAd3lczinHVKpJL0I/na4laYxHR3MsMDWj0zdjp5gXunD4CAOtY
	FAbBQOu3ESeb5L11LpV/DTnih2+sefS86nWRDiQ1v2ewaGVFz2ZaNPthlLQu+qWU
	AyfPbJ6iM1Vag9Lso9AFLf+ej0ZxVjAO6W1kKKZPghn5GsC5bBjaLgwpC8BHSYiP
	6l1n8ajGwCWOeZYUA9hWeWhw+cxE6aayMUeg8dBIZayUuyfXhZvhLixOSJrkKC+1
	7t/HoZu9FcIBmW7IgVaRJpZbD7RFN5meeD/TpPO3mtjgz3Pg==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnkc0e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:30:44 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-681fa0994efso1667770d50.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 07:30:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797953444; x=1798558244; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1iCJli4tZnCn7IQ8xSHwyS7xFENtXC9kt71mYl+yJ7M=;
        b=E/M9ls8L1EFfE2PKDt5FdiZG4B4tQCa6oRrIIhU7HMRcfnfrhRbtXVUOLAGXTA2EOn
         yKQSC2VuKNDx+pk34ksms2/1PNHOCeKjEXUQiaLjcgMBF6U2lRtYbNUopyuAutqfOqxB
         8bRSrDhJWE1cwi7NVCnkpyL1uKKsHn/yKQh6xFt1vQ/Mf7A2dS9Fk5k710CSXdI0cbjT
         M1uqOddoGSz1pplD39UoFueD6LWzUI4iioBv1Vd52HdQB4n352oFIuJd5kC5ZB332qi5
         oJrc5lGYyk1hxupoyEVYVYSS/stDzOfLX0c2SraBTASuCwRdaGHKJkNQOqLS1d+pKQT5
         gQPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953444; x=1798558244;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1iCJli4tZnCn7IQ8xSHwyS7xFENtXC9kt71mYl+yJ7M=;
        b=2cM17lBH7LUSHyJrKTppDD02pfBoZD1QJTS38XleturU5rX1/q7vlEeqzD0Owfbf7X
         tY7xVZo5xTo2PZPZiIT3yqGkLlRb8T9Kp/VqhQPo7kPIreePt038D5by7oy36hBs7RXl
         dfEXvX1jq4nFkw2PK9HEslLKu/7I/49+/LKtscAAUr/k2weGB15F36l/Jin4+YG2brKv
         PfEf2zp5yhjElgbGxvTmt5V6IVfmGpipILszp5Y8Q2q74uwQS8OFdwEpA7YpHX/q7a8V
         1u9dClbb5Uc6/lXmxmURF6oGE+dPHen6ELytv+FXjXeU+ZuUhFgwOTMl7AxHkhzn6ZmA
         ZbFw==
X-Forwarded-Encrypted: i=1; AL+hErGr8KDQGSpyDwVg1v3rse/ByLTJwkDDoad/0ZKiPWqd3Y7uBQnEOatJSdxxwiKuSSJBs3n7DFjmOhCO@vger.kernel.org
X-Gm-Message-State: AB4q+uHGxYBTtSO9/priaYtbe0QpVzSVP48BjzAUMkNduSd3bTcPdhb8
	RYBlw430PuGRSLDPnYdtt940dFIbVt4Y6aGsn915liqVOJ+pWqwdIJVgMFwsHM/Et9edohr9h17
	cCVgHscU+kzGarNlaS72d4KwK37GOYr8o/LWnGJWkzfqLuRI45xP0tHPoT0fQ2Nhr
X-Gm-Gg: AZFdTZeQfKZAUDbzKj3LyN6b5FX6h2Nm2JKG/gZS9qey0OaVz4vgfRlYXFFLaTcYig/
	/QgEcA62LvvtwMSkbY6AfeAM6INhXOSa8h4EoMdB4THIB07HtOkylbfEwtOnLYOtGM9UfkClwHt
	cS38Gum48pHFXUf0zoeUQfDnGorcI3MZpgzIOru4YF91XQITIuRYVrfuCHi/ShcWBx7bVIU0JW8
	LA8g9IJYFTjhpf+jRhkDLv0g9vhp4oW5/vCuNHpJVlCKZOq3BS9FDryH/IbIm2D6wUveD06AIOv
	i+JCjzrBFKLtl9dmqOUpXjHTxLoEusAIQucwCSgzUgABFK/I+Z1YahHWAsl9yztOK4eyZVXR1zR
	XxXDexuG+n6GWp53S05K5/PytgkXsDlY2DzZ9/fchyE1roxDVUyvDW2hJN5w6wzGXc0+zRsg8pZ
	rcIX4mXY+/osXh3ATVHyK3nSHTAIEF7wgFsfuZdsj0ft2CEl5Xtnn48hk=
X-Received: by 2002:a05:690e:118a:b0:680:ae75:6db6 with SMTP id 956f58d0204a3-6820eb3df56mr620713d50.58.1797953443635;
        Tue, 22 Dec 2026 07:30:43 -0800 (PST)
X-Received: by 2002:a05:690e:118a:b0:680:ae75:6db6 with SMTP id 956f58d0204a3-6820eb3df56mr620699d50.58.1797953442994;
        Tue, 22 Dec 2026 07:30:42 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e8949b64sm3305879d50.19.2026.12.22.07.30.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:30:42 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: [PATCH v2] arm64: dts: qcom: nord: add the missing CRYPTO0 stream ID
Date: Tue, 22 Dec 2026 10:30:41 -0500
Message-ID: <179795344121.59411.1885552752422548633@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-ORIG-GUID: q2M1bpktLVOZ3405K5nXCjaPPsSiF_OH
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b2a97a4 cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=L6gP8EPq5Kji612S18UA:9 a=QEXdDO2ut3YA:10
 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NSBTYWx0ZWRfX8m1ubfLoWo9y
 25y/zlD/tjNWC89Vu/fDbsIeyVQmTFGwhoohtzmXTPZ2oaR+NPCVAgp+t2DoyXfO/oy88JS9Ri5
 SvyHpVILD3/iO7675xnLMTOwFQrdf/c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NSBTYWx0ZWRfXyD5M/Gnr31Yt
 HPDI07UnXr7Pidjh35n7NsyAt+EAo5QUS9AvoJfH1QQhY/x6de204gA5qFooxVCT/BbHe+ko/Ob
 cj/4t4zMi/DwRutkSl/tXpRAlkRKFv8UcR1OZ6X1f5q39SyVgFdL5WnyDn2VXcB0DE/pYpG6j4g
 Th62SV0uQ32HrCXLHsc8K//nyP5eJywn3nizcMFkLmzHBxZOlA4bQw50pa9Mdh2d/ndCVsiCquf
 TjvQOoe1dYIUYjKsw0US66iikhX9hnMmin1gblvJAK8BvBHQGyRbF4xahN3fO0nsm02RYIHG5dC
 tAeXsL5txMwzwb2OmGJdVhE0D1VMlJW+wpdIZhenaBhoPxwSft/K11qQrF+CE6Y0EIwcoKBMu+a
 4Jvu6LypfGNFmzB2r2FP7dMxSCyUtSuwZPNIV0Q9TkpFSJ0OCRleiYpMNB84YCHHW5aMZg7gFPh
 dQGtABUqnqJL5DEHoJA==
X-Proofpoint-GUID: q2M1bpktLVOZ3405K5nXCjaPPsSiF_OH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220045

The CRYPTO0 BAM on Nord fetches its descriptors on SMMU stream 0x1689
while the engine moves request data on 0x1681. The crypto and cryptobam
nodes only list 0x1689, so the first request pushed through the engine
resets the SoC.

List both streams on both nodes, as on other Qualcomm SoCs, so the
engine and its BAM share one IOMMU domain.

Fixes: 5e97460df08d ("arm64: dts: qcom: Add device tree for Nord SoC series")
Cc: stable@vger.kernel.org
Reported-by: Bartosz Golaszewski <brgl@kernel.org>
Tested-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
---
Changes in v2:
- Cc stable, as suggested by Shawn
- Collect Tested-by
- No code change
- Link to v1: https://lore.kernel.org/r/179774152738.10793.9216951725057115256@oss.qualcomm.com

 arch/arm64/boot/dts/qcom/nord.dtsi | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc4961..fc4814f6325f4 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -2183,7 +2183,8 @@
 			reg = <0x0 0x01dc4000 0x0 0x28000>;
 			interrupts = <GIC_SPI 272 IRQ_TYPE_LEVEL_HIGH>;
 			#dma-cells = <1>;
-			iommus = <&apps_smmu_0 0x1689 0>;
+			iommus = <&apps_smmu_0 0x1681 0>,
+				 <&apps_smmu_0 0x1689 0>;
 			qcom,ee = <0>;
 			qcom,num-ees = <4>;
 			num-channels = <20>;
@@ -2195,7 +2196,8 @@
 			reg = <0x0 0x01dfa000 0x0 0x6000>;
 			dmas = <&cryptobam 4>, <&cryptobam 5>;
 			dma-names = "rx", "tx";
-			iommus = <&apps_smmu_0 0x1689 0>;
+			iommus = <&apps_smmu_0 0x1681 0>,
+				 <&apps_smmu_0 0x1689 0>;
 
 			/* It stops nord-gearvm variant from booting to console */
 			status = "disabled";

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
