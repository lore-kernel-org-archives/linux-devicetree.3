Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016355;
	b=erj2vmAUDPGBP/EsA7lhMslwn6FAxEf+kXx1E5oWAZ2dyegw3HLDuhSb0ku6idUDUCXB
	 ErF652QTf5s38u9eBy20laFUw7WXkGLkcyXrCJUDXDuqwxuNTjId51h3IzcL1rWtrhx52
	 +qQoD/HiGDzFBfUN6iDfuqjJ0qaXdls/Pbsd0Z7uFJe7mRgjYFkpm15xrg40mujZVn5ph
	 iUccMf9nq9bir67sjjVI630Q488El1+QJ7AbyI+JkQZZg26ZGIThAv9TgYrhd+bmPZPCd
	 mFdmOe9tjmmFXtD33gJ7WCsGEabXcMmPtn43MupBH9+2ySVmQI6qo1OVsBuXV6UEy6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016355;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ISQhLx3ArYfijxZwKEZRM8rKEPWKsHja8PbdXb+NPzk=;
	b=dNWSTTvakHKVx4tbO/woq1GKKaN6KJbe+uUTsbMJop9pxeEVeDHKmbED7OlY8bpgX+cN
	 1Rp7hraUjtlmgdqOci2gzE+iDDcoEqo86yFh0sOxsN6ug9M1Fesm8bFjxhOuBDzvHqlnA
	 w4rPY6ffIp4HBrETHg79FUX2q6SeeGrjcP3GUqUevdXHKn/a5xP2M0/BaJSZh9GcmYky0
	 a/AUqHp94m8gxGYm/iNKslMVpVd+z1Rj2PpBwbsa7Ua+YkpLAkxjis+gfPZmWmMA9DtbA
	 ogvzDTZOutIV4U/kA9rgdikUPI0RPaZwrvghLYGKmXlTvXJr6Ix70XtBPgUsV/gUK+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anmJ6a62;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UYX57+km;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8DA3606A337
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8DA3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anmJ6a62;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UYX57+km
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pSrT2101080
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:59:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ISQhLx3ArYfijxZwKEZRM8rKEPWKsHja8PbdXb+NPzk=; b=anmJ6a62rniT8pIL
	XkaLBxnChkPHVIHK1in3VEQU6K9fZNoRWslkZA4976N6zoEubF3xrz3ujZOm2bGS
	HJvbGRiTyMk2ZX48y8axZu1MgoWvK9L8kyX7/+6gmflpc9NwPfUJlvxcnVswM/JK
	GUVzMwBSK5xvcUUXZaFTkg3zTIOk2h2dgMSUFA4ugdfgi9rm9O2PiuwcTYzAB4bd
	gVrjNz5Gx5UZ1yHmpJotFz50JMfjIWLuce8/sLKGbfhQu/yRKMU+PywPIFDC+dLo
	pl7RHM1LkSZjP6VPKBqFkPgSZvMqXazFafOKFl+c38t8NywDSWFkPdXNIXsdjRHZ
	NXu1qw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqwacaw0h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:59:14 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f59742e5d1so16084745ad.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016353; x=1798621153; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ISQhLx3ArYfijxZwKEZRM8rKEPWKsHja8PbdXb+NPzk=;
        b=UYX57+km1xoqbi4XfefCDir1aDc4axUvzY+g+IEMcRw7PRKI2VwzeD0P7nQ6FgzE7z
         KZeKVUE+Oj+JKj4Ms4xrndhjb9AoTthASOxTtv+fVbMoTwuUGSqSJN3uVZpDQTmRLKjo
         GJP8Y/aU01N7o5FUvBcLAgliCWdKPZfUoCEXabrOXgr6R9r9ehqsT+R6tPmAsfMrfxYT
         TWxVH4zwvuFok/N6m3CWGoCI4d4bimw/duSeNIYaak2mK9ITeDXzDryveHKJ+/eCMvjq
         GECh+In3kjNE85HXYOTzxbcjbdqTkbZ2TQ1D+h8rQsl07TSIPgXOEWFqo/6MdZpsfj5o
         visQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016353; x=1798621153;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ISQhLx3ArYfijxZwKEZRM8rKEPWKsHja8PbdXb+NPzk=;
        b=bZFCwzMiuxRdh9auxS/oy+KeMhPcc110yzinazIpD1ZKmsSAyPDmKbkiL49hLz7Nik
         65Tm8T454ecCbkQtlPdViTDtd7r1FmbpkC8O4ztzLzbQ3YsP4anH1sRt3krFuYmURQd0
         +ALfApv8XtFlQRq9MpJXxHHIHQKCuhbK70IgEZ94BvF6kzE4xJflKtG9BevgSA0Iqd6C
         SlffSPX+GPabOav2k6isT+IDcDErWQgkRNa2BOsZ38Uo77xOumI6tYaTOLJrvw76ocjV
         gtBa7dXs+1HqWtmfQ9eyqLilf/RUcLaoU+AxkE6XuWdY9/nvXt3tafqOQ72suKrZFint
         f2FA==
X-Forwarded-Encrypted: i=1; AL+hErH+qS1+ERihN4WSg0SSny9JAABw+7QRVe1EnJR4DSoGZqpoKvg0PgmG1PoDMgYIQjspFnB5FLG95YCg@vger.kernel.org
X-Gm-Message-State: AB4q+uEvznrFcnM+1Ozc4C3Rb7IX6OAOCogW363wJblu36XlSQEHx9MV
	fNBhX6axLZMhlmPIQBV3F2KX7u2RIoOaMSMJgl2V0Pm5XYx11h94oShmocsEdTBd8YqcvvH9rRX
	SUCvQeBV/oKBLuL0H2yIDTrR8jZd/zh82Xf383neDOFBV+bv31iw42cWq+2LJJpyC
X-Gm-Gg: AZFdTZfIGvDnl/wgLkUDRf7toQVKU7B4kh6/hKjF55kbQC01tNe6lOqfOGVi15Cw0H+
	6PGqiNpl9nU1X8maRcWSClZZGEGLYND8ek0+Vwmt8YyrTojJPtgsLwPnA6cPLfFkIngNQVuFLRF
	H66gd0m2nAR+utUIH6fWa4/wsC2xEupjF1/Grkk6pUOXgC+e5LRAXSmfUNDWjMVJiRF0IgbOkf/
	f5Q6tMMYUgPcpLRqU+dpXOqQQwncZoa/bQBm33uUyQWbXmtbUUsqjwTHyWbw0ECk8Dm1UwzAMOG
	olUYhDnSBgQ+inUq/S/54l7FjjRLhPDuQpfIMcHj6NN3CHdexqyYy5SPD0ppwgX2Qcy/RFoSMDx
	2sM3208H6SMe3qbACV3/SgfR8Vqo0pGFJfGPS9zKmSz5ek/n7gXTCSBMTLR3Q7IGtwp8bx2fZVm
	Xx+i/0ku2+uZEC/mtDxJI4IVa393Ah1M0Z08ZB4sotqUbvLdmrxQ==
X-Received: by 2002:a17:902:ec86:b0:2f7:1d68:796c with SMTP id d9443c01a7336-2f7722e91e1mr43018615ad.36.1798016353498;
        Wed, 23 Dec 2026 00:59:13 -0800 (PST)
X-Received: by 2002:a17:902:ec86:b0:2f7:1d68:796c with SMTP id d9443c01a7336-2f7722e91e1mr43018435ad.36.1798016353015;
        Wed, 23 Dec 2026 00:59:13 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.59.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:59:12 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:08 +0800
Subject: [PATCH 7/9] arm64: dts: qcom: shikra: Add dump-table node to SRAM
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
Message-Id: <20261223-memory_dump-v1-7-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
In-Reply-To: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        Yushan Li <yushan.li@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016321; l=1218;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=Szb6PpFV4R4y+mUwTHNgSWQadmPRRtYaaTuaL1etNZg=;
 b=X6TEuGryApbByZG5V8K4Czv9MFpRMT6IM6w8HXmEuxfodlfSXkw/vnQQ5INtOfmvcGSvm7cr8
 3+ZVQlgwW1QAroUITjVkqUToaJBDKumwwXyVPxBVOGkBnC0fhbNTWMZ
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-GUID: xRzpnIMft18G9POKJEnlafJ2xBghVmwF
X-Authority-Analysis: v=2.4 cv=dqZOmFg4 c=1 sm=1 tr=0 ts=6b2b8d62 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Mt9Fy9zxpZO5dfVgOBEA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX7kLuysdCgCXb
 yCniId4fPQ61+Pd+6s2gumkOuiPgo7KmvyOb6oItHYYhO2fUzSfWJNhrX4Aegf5wSAweibwLpw6
 N/vmYtTxzmcAWi9I4NNvZuCQvXZ3IhIqu2/tMIZD+DE/qgeWvoIDG+RypTdDpbOJdPe487zl6Ub
 Erw3pFkmotDohUCOmbZluMCHc/0DW2YZseNe18iaHQtTZywC/nvZFkoid4AXjMBtFtVqrCXne2b
 5Lq7JH0yzneXE8FgmQB6Vx6A0Y0NayPfsQ40Omc47yyyWQWI2sGX8BhHpnWKfkr0NnmV8O0tXHu
 7QrpDY/K2xEuPk+q7HZeJ0yzVPpBw/zoTiQFXgE1gx1cL3VXmO/8LyaQByi5UxBDasJkmW6a9vS
 wSZWMRduH3PqRzahXGXzBDOYykQDH0Mo1BWlbKASl9Txt7iT9I2AkCQU9qhG7aHpvfSlUpuO/8r
 NoYYhonqYNBNxIFVnlg==
X-Proofpoint-ORIG-GUID: xRzpnIMft18G9POKJEnlafJ2xBghVmwF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX/nWFe1IegPnf
 YaIKR7yMTWeBL+He7WyjEZnaGvP/1kUNJTYnS/5BJWJxeYbYDxmyX8cnhwXu820gdB28t/asdlT
 QJYrClV5VZljcv1McpIeHKJTRJNDg/s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 clxscore=1011
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230033

After a crash that ends in a warm reset, firmware finds
the dump table through two words kept in always-on SRAM:
the physical address of the table and its total size.
Their offsets are fixed by the SoC's SRAM layout.

Describe them with a dump-table-sram node under the SRAM.
Shikra firmware parses 48-byte dump table entries, hence the
qcom,dump-table-48 fallback compatible.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db175698..5c1f020df83e 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -4218,6 +4218,13 @@ sram@c11e000 {
 			#address-cells = <1>;
 			#size-cells = <1>;
 
+			dump-table-sram@10 {
+				compatible = "qcom,shikra-dump-table",
+					     "qcom,dump-table-48";
+				reg = <0x10 0x8>,
+				      <0x734 0x8>;
+			};
+
 			pil-sram@94c {
 				compatible = "qcom,pil-reloc-info";
 				reg = <0x94c 0xc8>;

-- 
2.43.0

