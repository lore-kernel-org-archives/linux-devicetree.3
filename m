Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641147;
	b=2zfWpdhD1h4xT3Rcjr/1T7d97txKmUxbFqjuqdLfxKNqpF8/Y1et8VTRkuYyuBXwgBW6
	 gRm7uryHslUhgNUcyo16rwPSAeG/2R5+fNi3mYnZdmI0V6M9l/bSS1nwQB+JHYTLIApXn
	 jKhcSiK/5G1P59g/ay7Pdy4iPeCI6tq3BNbASBFcGrPAKKA8WgZ3T7zi+AZh2GCstfrSS
	 2ihYhngtiI6MYksZCuK5pxVjEFAeYPbfQbiy5ucX6MfyGNejeL4ErAHPAF1eiL+qg+ozM
	 bl/kPFt4uHu+NPlPJoA2pH6C0EHwwz5tCr/3Nk/wS0hXR7hOHeh7np0tSuRD/LVjnag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641147;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ApOkP7HtcTMYqkMTMlydez/7JDwZcrN3DZTHEnuS8JE=;
	b=0FO5A89MQ0fnPkLoGPa4iP84yf8I7ygPIcR7JDUaTSX8DFKMbYuXdk92OUPtsLHWIsxS
	 nM+DU5qXdZrYwMsUtlOCYeld3rkl7HKY/PFaOIoZ0MznxJEO4jGmf3ua3eLoplQ76lawD
	 1wAQRBuYenIOmyORmKdCAIazRegqsVjOE6vw/aJir4ytaAAiHjoaq/tO/NjK8ES2ZKLBy
	 UX3cBuG9fuc26gfW/+Fx2uYzok0smxZo3e72tUuSyfRjgipJFBfMnNGx0Xwir+9glJXVJ
	 jDGkCXSbAtRrI1kFrKTegHE8fHJKfgBtpuWkKI2hpW7iEBhPtI/RSCGMxsWnWzu4K1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L39X0eZu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hsh30/o+";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3A2606A33D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 10:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C3A2606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L39X0eZu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hsh30/o+
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ7IF3437467
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 10:59:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ApOkP7HtcTMYqkMTMlydez/7JDwZcrN3DZTHEnuS8JE=; b=L39X0eZu5px5IiUJ
	k5xPBk+siGFXQXuZhwLIXOt2SVEv8WRYqyvDmJlnqI+3Io8N3D3hTfoO7GS/xs/o
	OM0n/QizY9F7uZ6sCiy+BkSprPG176n4j/UxJANIPRqLayiyqRHq/cEP2qrfEVZY
	mPKIIPsup4hMhJrYK3gO8xcqmj5JzekN7AVuuUEmL0tTF9bHDZ/LOcl80iUOxGoG
	YjMJTm/hx5HALIOp6ncBb+Kcw/WFnkvUKxjeGvWuAJA2mnQA8istD/W6LcBH8Cha
	2wP5jsY+uOL0O9D6cMahAqUU080j7NJrx8FsEIui0EFCRdX7bVTmEKusqxk66afY
	XQMppw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc75ts-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:59:05 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41f4ca1bfso3138684a91.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 02:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796641145; x=1797245945; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ApOkP7HtcTMYqkMTMlydez/7JDwZcrN3DZTHEnuS8JE=;
        b=hsh30/o+mJJHWhUGNFILGBiGFp8P4thSGFql8AUFKcJHxOHNq7XUenN/bl7+ZM7eCB
         3YIf44qUX2Dh2MxSfXX37WFcZXigufKAEFKwLWRq5P5mqQcGVQeMuwVO4QCm1fOAb6uz
         +v1SJNA92iN9Gg+MCgCNGOvnldkx56sRq/GniIJCHXszz1pFWCgTx69hAR9aNr2FZoRD
         0RFFj+jXfhVMHRI/qroJXml9EFOKmnpozJQJuAqSn0whjrptyAfToICrwttGS79g9U8G
         9p26G72gkFY8Pc8iATDZ4GQuOCswEpniDpLYmFL1Yc0Fu8TQ4CNbh0VLB8YP58dkUZ0r
         Lp9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796641145; x=1797245945;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ApOkP7HtcTMYqkMTMlydez/7JDwZcrN3DZTHEnuS8JE=;
        b=r/AUDKYwzTrjiPaFCujAAumoPXAg0sT0f6rSRVoi4gRvJfhYvxBmw+6O+dnFW0sC8B
         OSxIBJ/waNJrj7l7i4/KbvLA+PppyYNf63WKqMCmxMGbTTIRms51PO+++lnD6U1U0n+X
         sX3ULOvqeR3ItWP/1GRdLwFG0A0jDJU5tTnJEBQaQcRikaddri6EqM4hqC02zse7ZMrf
         BqqS3NjhIPZyZsz8ipaBoCvM/JCcuI3BIjgHGDfIk0H5vOgq5yTb9NvxiyoKcCxOhQzT
         m9cIwFUcp5ACFPEcgjIhHDK7ulFUT3mVx8tLbGcZ3mHL1y9Fp42hmbRwx5RVuOIGOR3Y
         IK5w==
X-Gm-Message-State: AB4q+uHj6bZTLBPGh+cbRh11WRBrSLRapa53fzMj8j7oJKX9rbBuc9lT
	lsoi2OmNSrNHec57kp5mV96s+WRuTt84zYYvFlQc6bQwc6UjqFfW8VwoAw1/MtzTnrdcL0Nh14x
	9K/06OsNXu+7rU22eOa3clGfoHee5UcNyGbOsZE5TJNgUDKom60wR6yt8+1/3Qrak
X-Gm-Gg: AZFdTZcHV2CvqRs5ZII/9jQ5brDd/EWtAnBMQ8G3xMZkyiU/nrSb5eaD6NxA9EddyWD
	LgQtje71idFOLn1QJ4l/MHDYYe6gRSSzPu9T+hsamaMWiK5eUNsN05OyrK7xGk1r66UqxgVOLD5
	PV0m9UF1UAi1TXbMhakmpSaiwF7uX90B1yMm6UKA+4AQmL/ME9hxKcdAyK2hAmY2hsuXpafhf86
	43zAs0bQWCdokITUTyjMfkji17xGmYx9GDMmehV1A9tZLQpmAkWypirFNrcFKIcBYs1J27/LRBQ
	Lzi21DiXpM5bPHFAfWt1UglssObcDq8J65BnrjIfTA15/YlHfuD9YBHA4SA51+gf/d9Rii5GyOH
	97+F/VxF+tT0hzWRZtCXitzEY6Tt+fWNx9wGumz7Ow/WQ6ZYOMw2cbkW9v1pDyU5LxboSskWs/y
	BArstnuFtvQKzEqCum0WwcioWtVS1aPImh
X-Received: by 2002:a17:90b:4f42:b0:3b5:a3:4433 with SMTP id 98e67ed59e1d1-3b5e0653f72mr8812853a91.34.1796641144557;
        Mon, 07 Dec 2026 02:59:04 -0800 (PST)
X-Received: by 2002:a17:90b:4f42:b0:3b5:a3:4433 with SMTP id 98e67ed59e1d1-3b5e0653f72mr8812835a91.34.1796641144126;
        Mon, 07 Dec 2026 02:59:04 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm21914978a91.12.2026.12.07.02.59.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:59:03 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 18:58:42 +0800
Subject: [PATCH v6 5/5] arm64: dts: qcom: Add eFuse nvmem cells for
 Ethernet MAC addresses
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
Message-Id: <20261207-nvmem-byte-mask-for-split-macaddr-v6-5-a2598b14abbb@oss.qualcomm.com>
References: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
In-Reply-To: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796641126; l=1661;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=4UbL+MzZaG3BpPxRAVoZOlnKVLCshCJaBnERzKz0mOU=;
 b=TXNDmqa5GmdTEzM/NU/bg1xvsLwBwnSUW625LvT5pfEGoiBCWRHVBIQhSOedw2mjIzu8Vsi5E
 PkSoncOzoHEAiSoDr1y7qt9129K96dI6zYy6f0zm1TEvhSoKyuHa4vJ
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX+/yJ8Y/41/Ie
 5FsWIaQjkmRsL2duthVsViTUMsKaUKTBslJZVLwfL6/kSlGxk/6L3Pd0PJFFjAlYCx9ntuLxLIn
 emccLFDXmMcs/DB2SVaP5aYzwqRw2Yg=
X-Proofpoint-ORIG-GUID: RDr-bXnaqwBBlKn0bA-dTpWwWhab6f_p
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX2vkKmBDUkG7L
 H6+eURulHqqOgrKqRJLjL21nF9vYri/x5sqYT1CmtJs7hqqkE4xOBedabzk7+PK2is0YlIdni7e
 iP3J9EQcoGphzH7KePViJnXp4AMpPCs9Fqd6MijUGV1AQzAPQInRQ88M5ZuECGsG9UPATMgo7JP
 gXJNFnPls3JwI9kYfCfwX8qvwcF5FNZWcxG0i5U4TqM+C+6/BhPRIfmK4hZ52cDuE9tm+y/JGj3
 WmuRFc+/GrPZDTXISIusGK02R7t53jC7E0U8v2RpgYrpvstqXUJVP9WbhMVeMTnEQmj0KOvH5Zy
 tFxTls+AjvcBY+R3LQN9VDetGztt8LGCNA84KheTi9t0hDdKSPQhAHv17bYMwqsfbJlEtAKpRWK
 s3qmZwrKwQJY79j5+zSeGVtgeLeyLXExRYWQPsWo1RtYLDFCaPoDWHKQWILf311YhyVRhqf5Dru
 6NMheT8OPiDeZ24K9Xg==
X-Proofpoint-GUID: RDr-bXnaqwBBlKn0bA-dTpWwWhab6f_p
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b169179 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=MQD3KQrEEL3jYbjohHwA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070033

Add a QFPROM eFuse node to expose the Ethernet MAC addresses for
EMAC0 and EMAC1 as nvmem cells.

The MAC addresses are stored in OEM_CONFIG8/9 registers starting at
0x360d4320:
  bytes 0-4  shared by both EMACs
  byte  5    last octet of EMAC0 MAC address
  byte  6    last octet of EMAC1 MAC address

EMAC0 reads six consecutive bytes (0-5), requiring no byte selection.
EMAC1 shares bytes 0-4 but takes byte 6 as its last octet, skipping
byte 5. A byte-mask of 0x5F (0b01011111) is used to select bytes
0,1,2,3,4,6 and compact them into the six-byte output buffer.

Only 8 bytes are mapped to avoid overlapping with adjacent QFPROM
devices in the register space.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index fdbe290350dd..8804629a9974 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -2116,6 +2116,26 @@ llcc: system-cache-controller@21800000 {
 				    "llcc_broadcast_base",
 				    "llcc_broadcast_and_base";
 		};
+
+		efuse: efuse@360d4320 {
+			compatible = "qcom,nord-qfprom", "qcom,qfprom";
+			reg = <0x0 0x360d4320 0x0 0x8>;
+
+			nvmem-layout {
+				compatible = "qcom,efuse-eth-mac";
+				#address-cells = <1>;
+				#size-cells = <1>;
+
+				eth0_mac: eth0-mac@1 {
+					reg = <0x0 0x6>;
+				};
+
+				eth1_mac: eth1-mac@2 {
+					reg = <0x0 0x7>;
+					qcom,byte-mask = <0x5f>;
+				};
+			};
+		};
 	};
 
 	arch_timer: timer {

-- 
2.34.1

