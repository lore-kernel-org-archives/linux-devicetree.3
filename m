Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601801;
	b=JcfCL39jZrmKH+Awh0rHmEVYvW7G51Ud5z6/y+oIBLLV50L2jwBhaLmqfoIcK6bGEEcK
	 FRgTNE8dz9Kn2zmWNc1bzcPmCDoSNGJZI36x5nN4TdEmd6V6Mhd9lehdEjY/fcT4nuwzy
	 e0B+bMzIEV4iNQ7dmWOIkWLk7fH1NOpOt2LKrUa7/MQQ8sGgScUeTicbpdTL+bQO2jymX
	 h63glbLpkTiHKSwmhfbUETXPyziTp4mIIru8yYn7KgoHqTXRl++cKiGfXFcsenpU7DRVv
	 mdxADub0CJDsInJuRAc8eKGjvVtYmNea70jqJoU45z2D697pI/UKAHbbdHvq1/ZnSmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601801;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Dgcm6XxeEiIZ3Ld3P5CbFUg8878OxuIp1Ym+4AyNtEM=;
	b=ojiBp73/8CcmskFtDrCNsjWRYAbnkFlqu/J3aZ3x+oI4BFFSNlt4o1ef4dn4ZAOMFyl3
	 zxrKoLvtYiZ0isObv+jIv1+FHRmntTP242CxVZstVTioi1MyTr8andDxcENK3k2XXvqZM
	 3lWH6wwoN6f/QWoVlZLROaixbFtIteYhEcKBeEPMmKQnZzBItH0FO1zTLuFa5mHY/5fr6
	 NWhV/Th7P1QWvK1xGIg6L7ZwAI87euwYv5ihVfQyxjFFaInz98OhQ/ggGmE8dAwKi2I1u
	 OY1S3IMVYPLONK+G9KVGTlmKswMI6YVitAtsywi0XU950J7vi6nWK5+pV4d7UO3Ftww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XnkW17Nk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="E/om0eHt";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C16D0606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C16D0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XnkW17Nk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E/om0eHt
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg6bQ2620400
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:49:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Dgcm6XxeEiIZ3Ld3P5CbFU
	g8878OxuIp1Ym+4AyNtEM=; b=XnkW17Nk2HNQqv9ggpQvDTbAhzsQuxLI0FtH23
	MrtnuVOb9I+A4Si2Nj4iLOc/MqpJD29TthJhOJbjT0gBb9BwsNq7DKQEB3XqW7aU
	UvTpL2luGN0rE5kWOcTYjigdehQ77EOqduprghvuKXmobkB2CPmGAGIuMJ0no+xP
	622U9hCLmM74IJhLkb6c5eFALkX576Cbziq1of3jIunLVeKpw/iR9NndckdrERGo
	hM+eX+FNlTqzNQ0XJaDuPeymT7WMi5kd+c2T/H0tNbQPLhHALXyh93n3476NkfTb
	7ivcm2uVE/sTBjPkWIHayeX+yPLI550nNUZXQ/GSqlyzUg0g==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7abyfx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:49:59 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99f22dec700so34005241.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:49:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797601799; x=1798206599; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Dgcm6XxeEiIZ3Ld3P5CbFUg8878OxuIp1Ym+4AyNtEM=;
        b=E/om0eHtm5uszx63Y9LVFMxcDr86RHGq0wZsRjwObAyRMJeGMqpfmwNOad6ytXBJDP
         FA9tRNL38H6Jnig+78Y+dJuzBT4LYpaklTz4Xte46UTZAX+SWvGh6cj3pP7tLjESH/Wi
         Str3MZev9Gzo2h7b89aMi9N1/dSNndWrgPvERAUR1c3ll5uln+oIc/nsLCVkeGmZmQQk
         vSUKc+Kp2+y0bRfdUIrNuIvSbJFhlgJg+Aq/LHxPOwmzpRuvoSKNPmJ7rg5Lji7Vgxis
         nPzyCewMBFeLWz/JfbreQSDN6tahmqp/uvd+wrEh6uO9rsA4xICvop+z36wOUnFGhgCE
         b1bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601799; x=1798206599;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Dgcm6XxeEiIZ3Ld3P5CbFUg8878OxuIp1Ym+4AyNtEM=;
        b=YheBDWSLRg0QGROx2hC91waVP36faBsnS6q4n670ZSpJz/yFyHwLnq6NJaBCegL0Bf
         O4HmL68evgK+3l7ROIVNoXstuwI0QOEdC2x/nUz1Ztq6+3DnV408YiqHWUF0FRaceRPZ
         /XjLXKCoAGKC4PVu4qDB0opzxHN466Ofm5v7mU7YDuwq0GYzWKFi1vh1uwevWnVmlMYB
         5tPX84A01dl/AY5LQ40z0ESw0eqb2AH4lyA97fY+cBiGm2CZM4Vr5sJWf14bJq+QTMnV
         kTmypRRJVBAfkRvtIGPgFKH6h07GBW1SnjBx6uDfZwpqizDXbBSEAESZOeUIsaglKhox
         W9Cg==
X-Forwarded-Encrypted: i=1; AL+hErHmBR3C5Sy4blDFHEx53bnE/LG+ddFhjlM2O/RnFY5iJKMiJyjEcee7fY+KCOKdONeU0RyW87+HhmV6@vger.kernel.org
X-Gm-Message-State: AB4q+uEHe6G5Qw5H49b1SO0ykx/4cyUXB0KhaAFWiCroNDywcmU3yCjx
	Z2je2WKbGqlCbli2YQosYFThW12xEeG7RNVipUF+c7tnebUeISHqlPhr2H5DU3TjOy4Fcthfi5i
	EmhWfHeWSqpGx9tLrPyAOxEui9PciQQu4NFZtWlC8bmaRdpiWx+NSPoxpKIhwBtRd
X-Gm-Gg: AZFdTZc12IoPsf8OjFgoXDc8lQ1pfF7VvxzUryxcOMPMCv659ieZ8aMTRaUpO5jdtmt
	h+suM/wxDu88Ztg9ni78eRBOlihonhaxwyykQOikGNvdlNfe2y6lcNx/kXoLt6hWSXMNUs1sIbT
	YMk9CKFFPvV/6hv9g1FBUFPPIFhWBgAcLbwqwYiGHpI+Nj76JZ4xsitWtgizzgNXseq/BJrdTkC
	+jOBUvhJxZKhn+rFl8Tqj5pMrDSlg806HhuhjKMI4EkAsnB3yAY6chm2Aem4UgtYH7Vp2wxsarN
	fjUOd1EJSUNk5ao/AfKvVVfz15WUFwvs3L5KJddN5Wcf7KCR+FxFYj2ay1BIaD+/6xsa0X7v0xZ
	MGnyHcpakfNMLzL0+jAvHVCLAanYZ2ZigbhUga9A8RC2iRSIi/IrS4KqBMpRRXi0ROoLJThbGAa
	MZ8mrjnk4XDdQjrXpnyA==
X-Received: by 2002:a05:6102:40ce:20b0:7dd:7e22:924f with SMTP id ada2fe7eead31-7dd7e229552mr606326137.3.1797601798802;
        Fri, 18 Dec 2026 05:49:58 -0800 (PST)
X-Received: by 2002:a05:6102:40ce:20b0:7dd:7e22:924f with SMTP id ada2fe7eead31-7dd7e229552mr606316137.3.1797601798323;
        Fri, 18 Dec 2026 05:49:58 -0800 (PST)
Received: from KDYBCIO.eu.qualcomm.com ([2a02:2a40:15fe:b200:38ad:59bc:bc31:9c3b])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm2694792a12.23.2026.12.18.05.49.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:49:56 -0800 (PST)
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:49:54 +0100
Subject: [PATCH] arm64: dts: qcom: hamoa: Include PDC port 162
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
Message-Id: <20261218-topic-hamoa_pcd-v1-1-c33cb7c96e60@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAE6JWsC/x3MQQqAIBBA0avErBNUKqqrRIQ5U82iFI0IxLsnL
 d/i/wSRAlOEsUoQ6OHI7ipQdQX2MNdOgrEYtNSd0qoXt/NsxWFOZxZvUaBsWrWSxgEJSuUDbfz
 +x2nO+QPMpvirYQAAAA==
X-Change-ID: 20261218-topic-hamoa_pcd-d0451be2d9de
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak <quic_rjendra@quicinc.com>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797601795; l=1216;
 i=konrad.dybcio@oss.qualcomm.com; s=20260604; h=from:subject:message-id;
 bh=4IFiX53jm3ws/xui6qQ1kps7m0HL1jhnmcToIFSaoWQ=;
 b=UVZYNvHZ+5bx7b7W5ThBQwUgPWaQ63/L5mk11aKvt5ICUuLZ0dUEBZ9xBjSqClU2XGNo9dvAL
 hxNcBwenSm4CSxFJUHQnmpMchjgmWed/Imfgn9qx+utKMDH23NAC6Nv
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=SGRRMmlLTuP/lGKdQ0f4KPvxn8VVsXtXaTpdGc8i82c=
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b253a07 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=h6oYaaR1sR4lmeu54lIA:9 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NCBTYWx0ZWRfX3uR1lvotpk4W
 BNR0yOu+h8ZJ5Ia2J3VkxngNK64t328UzlCIuE3krxhUQKXgmPfnTHNHtHnxSpfa7YR7niWLiLr
 iWmxjuM+3BEf2z1+/BmU5cTjm3UzuBs=
X-Proofpoint-GUID: dX-K6FgTuXoIvbjGtg_rDDHaGHBRMRDu
X-Proofpoint-ORIG-GUID: dX-K6FgTuXoIvbjGtg_rDDHaGHBRMRDu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NCBTYWx0ZWRfX7fAE/C0R1SMz
 XArja5jo+iduho6+snHJEEbd/YQfaXlvZTEND8CJnrQHbLp/gGCuYP0Qpq56FiVJf5++77CuGrQ
 IjqdJQAnkvYEsoX2YCISZEDjro2ALA/LEqWMC/xNcvniVjBXvMgGcsg/+eGwU3YVV9S/KkbeQT+
 3tQDro81dbwfGwRjrFsIc4CGjKgiSpvq2mzBBngfW4BG3/eAbZDruXpMxWPPmQLdu2vqJTmobOC
 65ZlyGhLuXITwIYL22kkLCHSyE9eDbA+tBkZapT3UEr4Q4CVlaXG9cW2JdIgtqsGgKpJPDfh5hq
 WpQpIqshSY+vvnq9HruYXDodf5e/y4Qzp5gGZxSLefbsaQ44IlhIZ8RZqzrfFFFl3lvOlNSnEua
 NWSUismoqX42dEk4RH6jbW82LTav9XKxYMsDMsY1uMSIhdZ8ghva9MccisNPk1WJBflacTSoNmE
 cIHfgDlPVwo3zMj1Wzw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180054

GPIO 232's wake interrupt uses PDC port 162, but the configured
range ends at port 161. This leaves its wake route unavailable.

Extend the final PDC range to include port 162, mapping it to
GIC SPI 835.

Fixes: af16b00578a7 ("arm64: dts: qcom: Add base X1E80100 dtsi and the QCP dts")
Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 7d540e8394522471484bfecfd54af05dba036bd2..857ff3c6dcd5b6f94e4d5d723dc6212bffa668c6 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -6262,7 +6262,7 @@ pdc: interrupt-controller@b220000 {
 
 			qcom,pdc-ranges = <0 480 42>, <42 251 5>,
 					  <47 522 52>, <99 609 32>,
-					  <131 717 12>, <143 816 19>;
+					  <131 717 12>, <143 816 20>;
 			#interrupt-cells = <2>;
 			interrupt-parent = <&intc>;
 			interrupt-controller;

---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261218-topic-hamoa_pcd-d0451be2d9de

Best regards,
-- 
Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

