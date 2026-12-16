Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422917;
	b=aOaF4cGXEC6J3+L34Rnjko+q9qtkreM6axKJ4nCBWZjiX8D8pxmRi+8S7ESowOQGXI57
	 r9E52kgTXQaLpWq3qTG+FqRlzp46uD49r7rTX02VOrgIWlSVSa+g4OOVJ9ccRtALmXz0e
	 2iHY9Np33rcDclAt217H6hRKzjdAtcCG2tCNVkPCSxt74HBqMsBAtsIhuDABKxHrZ0Duk
	 aGkMRzaa8zOBhQETPsPv4f/AmAc4X5gHyXWx4SdzRcB8aFWbQdhhwMqjYKve1EjC+fTmg
	 6Jv0EkdhXrmWaG61OLyDkA0KIAN32CzJK2Tk/MQeG4nQrif1SOnvLLi1ZC4pK/06B+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422917;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dXC+ReC38l1oTtvy1iX1BeLxRJmNYFb1zSt/G3R/SW4=;
	b=X7vxdkKBH7DDw12bpALoKyQmMtds24s8ivoVHr90MBG4PqRMWwhH6Ax41IehNNalht1p
	 GOKCkS8bhUXpsuELVtOPXkiksIKtNTA5agmLw42ofkdROlv/Vhpw4oitJf0Lgwk/61qRD
	 h+LsAS0Q3LKEnH6ug2fYqNkOsp2vkpk2leE0PyqgwUf5ErdKIcbxlrSy9SIQDiDRE9bnG
	 g+0KJQpCwUH/y20lQ9O+2scvpjmmNWseLdtc5zKVIgnVrs4Cqj9ruHWxCTU1d+MN9MEoc
	 p/QjxIYsQInN2oUWJn6TBautgH+jhBuYfA48+wtF+bOOAvxA6joxLzHLalU9HPPu2iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hbh3GjpV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Co477rhm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 707D4606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 707D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hbh3GjpV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Co477rhm
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbEfN2331009
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:08:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=dXC+ReC38l1oTtvy1iX1Be
	LxRJmNYFb1zSt/G3R/SW4=; b=Hbh3GjpVDaFBsfu7p5Vvqamcc2JUG+86HiH6O1
	AC9RkKqreBcGSXOp3XEtTm2i9Lr8fs8xZrTcdsH3+b1DMCLZCGByMno05G5JqpyY
	HcY/kZYP0++pd9oirjji6RnSkrhEhg+bNqXZKW/V54c+b7J6fYIRc4XGOFZ1fE8l
	w4kBiBG4R3rbWP0TerXgVprsOzF35d+Lpr5W4Se8GakBg8SH6dqaX2X5oAqmAGg4
	cKX7ue3ata/0wAepS5RbdrRf10t85nzUqpBmYrgz8KlNEDa1hAaZnPb6eY07ZonO
	SXFn7jx9hDZpxfmhy6Q+fByhiesnJEae7dNkV5wyoSghP+UA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53nvg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:08:35 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so1309835b3a.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:08:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797422915; x=1798027715; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dXC+ReC38l1oTtvy1iX1BeLxRJmNYFb1zSt/G3R/SW4=;
        b=Co477rhm3ZXInoAWMbDiHEhvWJTbmvdcf1JsntJiqaw8DzaxksdF3yaUTMmTDyWF9g
         J6luQQvTEGlLiIvZt4O2f4HBuP0RSWu5pw3klOTr8o8x9YTKQhWbXDyqnYWNk5HqzpBW
         z3b7lrKIZ5m4hasYAh9cfnLUE/3E0FBSTz/0Mbd2ByNnpgmGh/bErzy/ki8aRe0CYo/J
         tQHEnrb+ycGsn2QBU/LndBym/bbhmzblxlmKkc31qx6PXJGUSulQxK2fojJoltqVTg2N
         6j4bgdoEswJ0d54REwi5GdKnnoZn4aY+INJC8254cBdcD8nv/k6csdi/w6tV3CYvE1IB
         Y3QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422915; x=1798027715;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dXC+ReC38l1oTtvy1iX1BeLxRJmNYFb1zSt/G3R/SW4=;
        b=kcsDxAqyEW+4fQ9v9sLWYRi7fv79H78zmbzJ+3aEiV1iuCunm0KD9SGQeZWEvxlVLK
         tEUQgbzJET9gBXZH/hm0dnZJrnxpGWEvopI6LgVyrUDP4ok0e884YNgnKhg8al4VXP5P
         R+WVEHpW+DDIdJcmh5mb6JGbTOEK4TVb/dRG2Tg9Er+WUzw8QynqSaEtiiVGq9zsicj7
         56/Dfc8lE5PNDbyR2r4H3wA+CGYPVl+okQXyCYIl0w/YS7d7f9uf8ONlNB53kyS/KMdW
         hAbtgT5dBMXw3tlsx6ZjLu/a6nZ/JiJjiFfPIYGrsKB3iLNhPzLFNH3pPtDmoqCHzFoU
         ieIA==
X-Forwarded-Encrypted: i=1; AL+hErE8t6/8Vh1lotfTp/cd+UE3VDqsvPpADo/guU5LX0naKwJ7Ysnu72AvTc3rfmyb3rihngUYRo+qZtQW@vger.kernel.org
X-Gm-Message-State: AB4q+uE6U9neEIonK1DELwp59ICyNMZCQOP5Vug4Cc0gMQIixr0K5Fhn
	Xq3V7dR/yaMItwQZgi80093CasqHK3KcOC5PBDcf0xhWV5ejOtMXOAo23ezf5z43Bd9uMz0CHfy
	HJOII1XpCUSlZyVSCfVZIQV1AOnE5BEx3E2kSHgXl3b4H2aJl8upAqKc3sHppLJ/R
X-Gm-Gg: AZFdTZc+ejh22QRY44g3sNIYTgFoGXq8jEGjcEFzUHYFNg8ziSaTFP4iBNAnxFS0yjB
	wpchs/Ru3EwB0xB3zAyr5wprgv/4Oo8lg8DGlHgdOkHwZR//B1v6FvIWKEEDS+B5fOPDK8ppL2V
	vhLWelD+U5qThO0BbgL7TTpm0hZuohfq7+yDic2pPK72GAXZaEAsGI40BJLoEY3HtGCTVgJ0G3K
	PJC40IFtx1uPXkmut9wpH3YJhNC0vLu7qF1R0dM0ciZAW3aPjM4Vx+kVN0gGKIoKteoq7dC6VzM
	UlLy4LqdPfKaP78V9M6n5lBP/aGvyBK0b3WSadHm8syxK4vxGDfwC0/xBjH5LuZx2s8mh9SWte/
	TYpyp5RJGws/2VgifHvJt33Kopy03nlmpIq/tAXre8lpOWWeX97MTN58N4HvHPX3WcsaLCw==
X-Received: by 2002:a05:6a00:3cc9:b0:8e2:1452:25f5 with SMTP id d2e1a72fcca58-8f08c547b89mr1775217b3a.11.1797422914427;
        Wed, 16 Dec 2026 04:08:34 -0800 (PST)
X-Received: by 2002:a05:6a00:3cc9:b0:8e2:1452:25f5 with SMTP id d2e1a72fcca58-8f08c547b89mr1775190b3a.11.1797422913843;
        Wed, 16 Dec 2026 04:08:33 -0800 (PST)
Received: from [10.213.99.236] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a59e2adsm4947844b3a.48.2026.12.16.04.08.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:08:33 -0800 (PST)
From: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:38:26 +0530
Subject: [PATCH v2] arm64: dts: qcom: nord: add CDSP FastRPC extended
 context bank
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
Message-Id: <20261216-nord-extended-mapping-v2-1-68aac1cb194a@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIADx/ImsC/22Pyw6CMBBFf4XM2pI+EAsxxv8wLAodsUZa7IAhM
 f679bFw4WaSk9y5jzsQRocEdXaHiDdHLvgEcpVBdzK+R+ZsYpBclkKKNfMhWobLhN6iZYMZR+d
 7Viktj1oWWJkS0u8Y8eiWt++h+TDN7Rm76WX2VUS8zilw+shgQCLzDqyz7TdP8c26KESuNqqsm
 BCMTuj71Czk/Rz2gSi/zubShWHI09nBb+80I7lwLcs/hVuuW94pwbWtbxKax+MJHbBwaQwBAAA
 =
X-Change-ID: 20261215-nord-extended-mapping-9382f824e9a6
To: Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Bharath Kumar <quic_bkumar@quicinc.com>, linux-arm-msm@vger.kernel.org,
        Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
        devicetree@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>,
        Chenna Kesava <quic_chennak@quicinc.com>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: FcVWsBoEbzyaBlWq22S-Mm1PYsjz2FhE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX5biilnWajZ2/
 AsSMsAjouVNt04LAlLIRnF5a5SsHBS7cztyEKMgdLZ6MJ8266VO0nRAN8/wjfFAA0NN5d+tUpcF
 3V2YG7K+TaXvS7tXn1OQ26Dw3fhOXwk=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b227f43 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=NfUO-WrJRyLi8qPaIQQA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfXxfdJ1gL75WmV
 4OcM47xpW+rXXuu5La5tQFNwnjJ6Pj95t6Dm1q6wZd0bHHuTfFZ7Lu03p+8HKYvZTEdujDfraqw
 dpD2MBJIOLk28qXj7JDF7hAd5RGwqUwck6qwDIKOgmq7phjwkMZbQyj1PRS36dLL37L6rhjBlkj
 GvUjQJZbnFTyPtVl4KmmeDq2gMYLJ0VBj1qFik4zGX74dtsTiBDH22lD9lMK6ski9xUXCD7R7zf
 KPkIIBIa3lIio7MaQy06xpwx+S0Ir2My24iYHtThKGlOxgw8/bViVUPKHtaQT+U5Wy6VwWGVQl1
 zQUiaEJZNfPxxpGt8ngePgq+E8DqggO75p69wcGmUO+bk+O/sKuk+NOkCk6QeHoj5nBEtoXqSPm
 pyYw/mpMesoVCCOAUSYaI/Injv6m3LDuItlJKWnmWJqiTFEjHBEuqeuwcdB6mESzV+KbCQZauJZ
 AjoY2js+M+6O+iDHd+Q==
X-Proofpoint-ORIG-GUID: FcVWsBoEbzyaBlWq22S-Mm1PYsjz2FhE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160048

Wire up the last compute-cb on each of nord's four CDSP instances
(compute-cb@d on cdsp0, cdsp1, cdsp2 and cdsp3) as a dedicated
extended IOVA context bank by adding iommu-ranges = <0x4 0x0 0xfc 0x0>,
restricting allocations on that bank to the extended 40-bit range
(16GiB base, ~1TiB size).

Bump #address-cells/#size-cells to <2> on the remoteproc, glink-edge
and fastrpc nodes of each CDSP instance to accommodate 64-bit
iommu-ranges values, and update every compute-cb reg property
accordingly.

Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
---
Changes in v2:
- Removed Link: tags from the commit message
- Rebased onto Shengchao Guo's compute-cb hex-naming patch and
  declared it as a prerequisite instead of folding it in silently
- Restored #address-cells/#size-cells on remoteproc and glink-edge
  nodes per review
- Link to v1: https://lore.kernel.org/all/20261215-nord-extended-mapping-v1-1-48ce24037036@oss.qualcomm.com/
---

---
 arch/arm64/boot/dts/qcom/nord.dtsi | 140 +++++++++++++++++++++----------------
 1 file changed, 80 insertions(+), 60 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index 3bae5438ba0c..79e676dc86c0 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -3054,6 +3054,8 @@ remoteproc_cdsp0: remoteproc@1f300000 {
 
 			qcom,smem-states = <&smp2p_cdsp0_out 0>;
 			qcom,smem-state-names = "stop";
+			#address-cells = <2>;
+			#size-cells = <2>;
 
 			status = "disabled";
 
@@ -3065,18 +3067,20 @@ IPCC_MPROC_SIGNAL_GLINK_QMP
 						 IPCC_MPROC_SIGNAL_GLINK_QMP>;
 				qcom,remote-pid = <5>;
 				label = "cdsp";
+				#address-cells = <2>;
+				#size-cells = <2>;
 
 				fastrpc {
 					compatible = "qcom,nord-fastrpc",
 						     "qcom,kaanapali-fastrpc";
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "cdsp";
-					#address-cells = <1>;
-					#size-cells = <0>;
+					#address-cells = <2>;
+					#size-cells = <2>;
 
 					compute-cb@1 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <1>;
+						reg = <0x0 0x1 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0301 0x0040>,
 							 <&apps_smmu_2 0x0341 0x0040>,
 							 <&apps_smmu_2 0x0361 0x0000>;
@@ -3085,7 +3089,7 @@ compute-cb@1 {
 
 					compute-cb@2 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <2>;
+						reg = <0x0 0x2 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0302 0x0040>,
 							 <&apps_smmu_2 0x0342 0x0040>,
 							 <&apps_smmu_2 0x0362 0x0000>;
@@ -3094,7 +3098,7 @@ compute-cb@2 {
 
 					compute-cb@3 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <3>;
+						reg = <0x0 0x3 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0303 0x0040>,
 							 <&apps_smmu_2 0x0343 0x0040>,
 							 <&apps_smmu_2 0x0363 0x0000>;
@@ -3103,7 +3107,7 @@ compute-cb@3 {
 
 					compute-cb@4 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <4>;
+						reg = <0x0 0x4 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0304 0x0040>,
 							 <&apps_smmu_2 0x0344 0x0040>,
 							 <&apps_smmu_2 0x0364 0x0000>;
@@ -3112,7 +3116,7 @@ compute-cb@4 {
 
 					compute-cb@5 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <5>;
+						reg = <0x0 0x5 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0305 0x0000>,
 							 <&apps_smmu_2 0x0345 0x0020>,
 							 <&apps_smmu_2 0x0365 0x0020>;
@@ -3121,7 +3125,7 @@ compute-cb@5 {
 
 					compute-cb@6 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <6>;
+						reg = <0x0 0x6 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0306 0x0040>,
 							 <&apps_smmu_2 0x0346 0x0040>,
 							 <&apps_smmu_2 0x0366 0x0000>;
@@ -3130,7 +3134,7 @@ compute-cb@6 {
 
 					compute-cb@7 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <7>;
+						reg = <0x0 0x7 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0307 0x0040>,
 							 <&apps_smmu_2 0x0347 0x0040>,
 							 <&apps_smmu_2 0x0367 0x0000>;
@@ -3139,7 +3143,7 @@ compute-cb@7 {
 
 					compute-cb@8 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <8>;
+						reg = <0x0 0x8 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0308 0x0040>,
 							 <&apps_smmu_2 0x0348 0x0040>,
 							 <&apps_smmu_2 0x0368 0x0000>;
@@ -3148,7 +3152,7 @@ compute-cb@8 {
 
 					compute-cb@9 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <9>;
+						reg = <0x0 0x9 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0309 0x0040>,
 							 <&apps_smmu_2 0x0349 0x0040>,
 							 <&apps_smmu_2 0x0369 0x0000>;
@@ -3157,7 +3161,7 @@ compute-cb@9 {
 
 					compute-cb@a {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0xa>;
+						reg = <0x0 0xa 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x030a 0x0040>,
 							 <&apps_smmu_2 0x034a 0x0040>,
 							 <&apps_smmu_2 0x036a 0x0000>;
@@ -3166,7 +3170,7 @@ compute-cb@a {
 
 					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0xb>;
+						reg = <0x0 0xb 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x030b 0x0040>,
 							 <&apps_smmu_2 0x034b 0x0040>,
 							 <&apps_smmu_2 0x036b 0x0000>;
@@ -3175,7 +3179,7 @@ compute-cb@b {
 
 					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0xc>;
+						reg = <0x0 0xc 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x030c 0x0040>,
 							 <&apps_smmu_2 0x034c 0x0040>,
 							 <&apps_smmu_2 0x036c 0x0000>;
@@ -3184,10 +3188,11 @@ compute-cb@c {
 
 					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0xd>;
+						reg = <0x0 0xd 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x030d 0x0000>,
 							 <&apps_smmu_2 0x034d 0x0020>,
 							 <&apps_smmu_2 0x036d 0x0020>;
+						iommu-ranges = <0x4 0x0 0xfc 0x0>;
 						dma-coherent;
 					};
 				};
@@ -3218,6 +3223,8 @@ remoteproc_cdsp1: remoteproc@1f700000 {
 
 			qcom,smem-states = <&smp2p_cdsp1_out 0>;
 			qcom,smem-state-names = "stop";
+			#address-cells = <2>;
+			#size-cells = <2>;
 
 			status = "disabled";
 
@@ -3229,18 +3236,20 @@ IPCC_MPROC_SIGNAL_GLINK_QMP
 						 IPCC_MPROC_SIGNAL_GLINK_QMP>;
 				qcom,remote-pid = <69>;
 				label = "cdsp";
+				#address-cells = <2>;
+				#size-cells = <2>;
 
 				fastrpc {
 					compatible = "qcom,nord-fastrpc",
 						     "qcom,kaanapali-fastrpc";
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "cdsp1";
-					#address-cells = <1>;
-					#size-cells = <0>;
+					#address-cells = <2>;
+					#size-cells = <2>;
 
 					compute-cb@1 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <1>;
+						reg = <0x0 0x1 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0701 0x0040>,
 							 <&apps_smmu_2 0x0741 0x0040>,
 							 <&apps_smmu_2 0x0761 0x0000>;
@@ -3249,7 +3258,7 @@ compute-cb@1 {
 
 					compute-cb@2 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <2>;
+						reg = <0x0 0x2 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0702 0x0040>,
 							 <&apps_smmu_2 0x0742 0x0040>,
 							 <&apps_smmu_2 0x0762 0x0000>;
@@ -3258,7 +3267,7 @@ compute-cb@2 {
 
 					compute-cb@3 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <3>;
+						reg = <0x0 0x3 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0703 0x0040>,
 							 <&apps_smmu_2 0x0743 0x0040>,
 							 <&apps_smmu_2 0x0763 0x0000>;
@@ -3267,7 +3276,7 @@ compute-cb@3 {
 
 					compute-cb@4 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <4>;
+						reg = <0x0 0x4 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0704 0x0040>,
 							 <&apps_smmu_2 0x0744 0x0040>,
 							 <&apps_smmu_2 0x0764 0x0000>;
@@ -3276,7 +3285,7 @@ compute-cb@4 {
 
 					compute-cb@5 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <5>;
+						reg = <0x0 0x5 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0705 0x0000>,
 							 <&apps_smmu_2 0x0745 0x0020>,
 							 <&apps_smmu_2 0x0765 0x0020>;
@@ -3285,7 +3294,7 @@ compute-cb@5 {
 
 					compute-cb@6 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <6>;
+						reg = <0x0 0x6 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0706 0x0040>,
 							 <&apps_smmu_2 0x0746 0x0040>,
 							 <&apps_smmu_2 0x0766 0x0000>;
@@ -3294,7 +3303,7 @@ compute-cb@6 {
 
 					compute-cb@7 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <7>;
+						reg = <0x0 0x7 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0707 0x0040>,
 							 <&apps_smmu_2 0x0747 0x0040>,
 							 <&apps_smmu_2 0x0767 0x0000>;
@@ -3303,7 +3312,7 @@ compute-cb@7 {
 
 					compute-cb@8 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <8>;
+						reg = <0x0 0x8 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0708 0x0040>,
 							 <&apps_smmu_2 0x0748 0x0040>,
 							 <&apps_smmu_2 0x0768 0x0000>;
@@ -3312,7 +3321,7 @@ compute-cb@8 {
 
 					compute-cb@9 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <9>;
+						reg = <0x0 0x9 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0709 0x0040>,
 							 <&apps_smmu_2 0x0749 0x0040>,
 							 <&apps_smmu_2 0x0769 0x0000>;
@@ -3321,7 +3330,7 @@ compute-cb@9 {
 
 					compute-cb@a {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0xa>;
+						reg = <0x0 0xa 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x070a 0x0040>,
 							 <&apps_smmu_2 0x074a 0x0040>,
 							 <&apps_smmu_2 0x076a 0x0000>;
@@ -3330,7 +3339,7 @@ compute-cb@a {
 
 					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0xb>;
+						reg = <0x0 0xb 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x070b 0x0040>,
 							 <&apps_smmu_2 0x074b 0x0040>,
 							 <&apps_smmu_2 0x076b 0x0000>;
@@ -3339,7 +3348,7 @@ compute-cb@b {
 
 					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0xc>;
+						reg = <0x0 0xc 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x070c 0x0040>,
 							 <&apps_smmu_2 0x074c 0x0040>,
 							 <&apps_smmu_2 0x076c 0x0000>;
@@ -3348,10 +3357,11 @@ compute-cb@c {
 
 					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0xd>;
+						reg = <0x0 0xd 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x070d 0x0000>,
 							 <&apps_smmu_2 0x074d 0x0020>,
 							 <&apps_smmu_2 0x076d 0x0020>;
+						iommu-ranges = <0x4 0x0 0xfc 0x0>;
 						dma-coherent;
 					};
 				};
@@ -3382,6 +3392,8 @@ remoteproc_cdsp2: remoteproc@1fb00000 {
 
 			qcom,smem-states = <&smp2p_cdsp2_out 0>;
 			qcom,smem-state-names = "stop";
+			#address-cells = <2>;
+			#size-cells = <2>;
 
 			status = "disabled";
 
@@ -3393,18 +3405,20 @@ IPCC_MPROC_SIGNAL_GLINK_QMP
 						 IPCC_MPROC_SIGNAL_GLINK_QMP>;
 				qcom,remote-pid = <133>;
 				label = "cdsp";
+				#address-cells = <2>;
+				#size-cells = <2>;
 
 				fastrpc {
 					compatible = "qcom,nord-fastrpc",
 						     "qcom,kaanapali-fastrpc";
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "cdsp2";
-					#address-cells = <1>;
-					#size-cells = <0>;
+					#address-cells = <2>;
+					#size-cells = <2>;
 
 					compute-cb@1 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <1>;
+						reg = <0x0 0x1 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b01 0x0040>,
 							 <&apps_smmu_2 0x0b41 0x0040>,
 							 <&apps_smmu_2 0x0b61 0x0000>;
@@ -3413,7 +3427,7 @@ compute-cb@1 {
 
 					compute-cb@2 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <2>;
+						reg = <0x0 0x2 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b02 0x0040>,
 							 <&apps_smmu_2 0x0b42 0x0040>,
 							 <&apps_smmu_2 0x0b62 0x0000>;
@@ -3422,7 +3436,7 @@ compute-cb@2 {
 
 					compute-cb@3 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <3>;
+						reg = <0x0 0x3 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b03 0x0040>,
 							 <&apps_smmu_2 0x0b43 0x0040>,
 							 <&apps_smmu_2 0x0b63 0x0000>;
@@ -3431,7 +3445,7 @@ compute-cb@3 {
 
 					compute-cb@4 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <4>;
+						reg = <0x0 0x4 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b04 0x0040>,
 							 <&apps_smmu_2 0x0b44 0x0040>,
 							 <&apps_smmu_2 0x0b64 0x0000>;
@@ -3440,7 +3454,7 @@ compute-cb@4 {
 
 					compute-cb@5 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <5>;
+						reg = <0x0 0x5 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b05 0x0000>,
 							 <&apps_smmu_2 0x0b45 0x0020>,
 							 <&apps_smmu_2 0x0b65 0x0020>;
@@ -3449,7 +3463,7 @@ compute-cb@5 {
 
 					compute-cb@6 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <6>;
+						reg = <0x0 0x6 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b06 0x0040>,
 							 <&apps_smmu_2 0x0b46 0x0040>,
 							 <&apps_smmu_2 0x0b66 0x0000>;
@@ -3458,7 +3472,7 @@ compute-cb@6 {
 
 					compute-cb@7 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <7>;
+						reg = <0x0 0x7 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b07 0x0040>,
 							 <&apps_smmu_2 0x0b47 0x0040>,
 							 <&apps_smmu_2 0x0b67 0x0000>;
@@ -3467,7 +3481,7 @@ compute-cb@7 {
 
 					compute-cb@8 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <8>;
+						reg = <0x0 0x8 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b08 0x0040>,
 							 <&apps_smmu_2 0x0b48 0x0040>,
 							 <&apps_smmu_2 0x0b68 0x0000>;
@@ -3476,7 +3490,7 @@ compute-cb@8 {
 
 					compute-cb@9 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <9>;
+						reg = <0x0 0x9 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b09 0x0040>,
 							 <&apps_smmu_2 0x0b49 0x0040>,
 							 <&apps_smmu_2 0x0b69 0x0000>;
@@ -3485,7 +3499,7 @@ compute-cb@9 {
 
 					compute-cb@a {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0xa>;
+						reg = <0x0 0xa 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b0a 0x0040>,
 							 <&apps_smmu_2 0x0b4a 0x0040>,
 							 <&apps_smmu_2 0x0b6a 0x0000>;
@@ -3494,7 +3508,7 @@ compute-cb@a {
 
 					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0xb>;
+						reg = <0x0 0xb 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b0b 0x0040>,
 							 <&apps_smmu_2 0x0b4b 0x0040>,
 							 <&apps_smmu_2 0x0b6b 0x0000>;
@@ -3503,7 +3517,7 @@ compute-cb@b {
 
 					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0xc>;
+						reg = <0x0 0xc 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b0c 0x0040>,
 							 <&apps_smmu_2 0x0b4c 0x0040>,
 							 <&apps_smmu_2 0x0b6c 0x0000>;
@@ -3512,10 +3526,11 @@ compute-cb@c {
 
 					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0xd>;
+						reg = <0x0 0xd 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0b0d 0x0000>,
 							 <&apps_smmu_2 0x0b4d 0x0020>,
 							 <&apps_smmu_2 0x0b6d 0x0020>;
+						iommu-ranges = <0x4 0x0 0xfc 0x0>;
 						dma-coherent;
 					};
 				};
@@ -3546,6 +3561,8 @@ remoteproc_cdsp3: remoteproc@1ff00000 {
 
 			qcom,smem-states = <&smp2p_cdsp3_out 0>;
 			qcom,smem-state-names = "stop";
+			#address-cells = <2>;
+			#size-cells = <2>;
 
 			status = "disabled";
 
@@ -3557,18 +3574,20 @@ IPCC_MPROC_SIGNAL_GLINK_QMP
 						 IPCC_MPROC_SIGNAL_GLINK_QMP>;
 				qcom,remote-pid = <197>;
 				label = "cdsp";
+				#address-cells = <2>;
+				#size-cells = <2>;
 
 				fastrpc {
 					compatible = "qcom,nord-fastrpc",
 						     "qcom,kaanapali-fastrpc";
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "cdsp3";
-					#address-cells = <1>;
-					#size-cells = <0>;
+					#address-cells = <2>;
+					#size-cells = <2>;
 
 					compute-cb@1 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <1>;
+						reg = <0x0 0x1 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f01 0x0040>,
 							 <&apps_smmu_2 0x0f41 0x0040>,
 							 <&apps_smmu_2 0x0f61 0x0000>;
@@ -3577,7 +3596,7 @@ compute-cb@1 {
 
 					compute-cb@2 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <2>;
+						reg = <0x0 0x2 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f02 0x0040>,
 							 <&apps_smmu_2 0x0f42 0x0040>,
 							 <&apps_smmu_2 0x0f62 0x0000>;
@@ -3586,7 +3605,7 @@ compute-cb@2 {
 
 					compute-cb@3 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <3>;
+						reg = <0x0 0x3 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f03 0x0040>,
 							 <&apps_smmu_2 0x0f43 0x0040>,
 							 <&apps_smmu_2 0x0f63 0x0000>;
@@ -3595,7 +3614,7 @@ compute-cb@3 {
 
 					compute-cb@4 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <4>;
+						reg = <0x0 0x4 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f04 0x0040>,
 							 <&apps_smmu_2 0x0f44 0x0040>,
 							 <&apps_smmu_2 0x0f64 0x0000>;
@@ -3604,7 +3623,7 @@ compute-cb@4 {
 
 					compute-cb@5 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <5>;
+						reg = <0x0 0x5 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f05 0x0000>,
 							 <&apps_smmu_2 0x0f45 0x0020>,
 							 <&apps_smmu_2 0x0f65 0x0020>;
@@ -3613,7 +3632,7 @@ compute-cb@5 {
 
 					compute-cb@6 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <6>;
+						reg = <0x0 0x6 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f06 0x0040>,
 							 <&apps_smmu_2 0x0f46 0x0040>,
 							 <&apps_smmu_2 0x0f66 0x0000>;
@@ -3622,7 +3641,7 @@ compute-cb@6 {
 
 					compute-cb@7 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <7>;
+						reg = <0x0 0x7 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f07 0x0040>,
 							 <&apps_smmu_2 0x0f47 0x0040>,
 							 <&apps_smmu_2 0x0f67 0x0000>;
@@ -3631,7 +3650,7 @@ compute-cb@7 {
 
 					compute-cb@8 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <8>;
+						reg = <0x0 0x8 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f08 0x0040>,
 							 <&apps_smmu_2 0x0f48 0x0040>,
 							 <&apps_smmu_2 0x0f68 0x0000>;
@@ -3640,7 +3659,7 @@ compute-cb@8 {
 
 					compute-cb@9 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <9>;
+						reg = <0x0 0x9 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f09 0x0040>,
 							 <&apps_smmu_2 0x0f49 0x0040>,
 							 <&apps_smmu_2 0x0f69 0x0000>;
@@ -3649,7 +3668,7 @@ compute-cb@9 {
 
 					compute-cb@a {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0xa>;
+						reg = <0x0 0xa 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f0a 0x0040>,
 							 <&apps_smmu_2 0x0f4a 0x0040>,
 							 <&apps_smmu_2 0x0f6a 0x0000>;
@@ -3658,7 +3677,7 @@ compute-cb@a {
 
 					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0xb>;
+						reg = <0x0 0xb 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f0b 0x0040>,
 							 <&apps_smmu_2 0x0f4b 0x0040>,
 							 <&apps_smmu_2 0x0f6b 0x0000>;
@@ -3667,7 +3686,7 @@ compute-cb@b {
 
 					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0xc>;
+						reg = <0x0 0xc 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f0c 0x0040>,
 							 <&apps_smmu_2 0x0f4c 0x0040>,
 							 <&apps_smmu_2 0x0f6c 0x0000>;
@@ -3676,10 +3695,11 @@ compute-cb@c {
 
 					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0xd>;
+						reg = <0x0 0xd 0x0 0x0>;
 						iommus = <&apps_smmu_2 0x0f0d 0x0000>,
 							 <&apps_smmu_2 0x0f4d 0x0020>,
 							 <&apps_smmu_2 0x0f6d 0x0020>;
+						iommu-ranges = <0x4 0x0 0xfc 0x0>;
 						dma-coherent;
 					};
 				};

---
base-commit: b79ac23d36816661557aff56951bc505de532db2
change-id: 20261215-nord-extended-mapping-9382f824e9a6
prerequisite-message-id: <20261213075441.37369-11-shengchao.guo@oss.qualcomm.com>
prerequisite-patch-id: b7e3c79d4c4217105215d83cdefc194502ca95c2
prerequisite-patch-id: 899753b3a8d8311f24ab8ce6e5e2004f7398f7c0
prerequisite-patch-id: 28f39cc45e390a5db2534f624819db820b51fc86
prerequisite-patch-id: ce7cfcc2a3ba11df0e7aa70071d63ec0997ce164
prerequisite-patch-id: 4b57b5667f96cac1e96ea9eddd4b989a07caa725
prerequisite-patch-id: f293638df17bfc6fcdeb431757bf8bccbe3ffef3
prerequisite-patch-id: 1de0cb8eacd9fbae10027f463490c87d3dde96bd
prerequisite-patch-id: 9f70f29e4fce154ee15c7f9252e3bccc566a2652
prerequisite-patch-id: c1ce7a5a862f1a676b14867610f4e12bcd273ff9
prerequisite-patch-id: 7470291f8f05d5ca99b9222826e6297e09f4334f
prerequisite-patch-id: f20a6fa75c4b52f6c6b58bc0130ff29dfdaf7fbc
prerequisite-patch-id: 6e1a2350eedb165f9bfb21c2fd8db0305bbe6d87
prerequisite-patch-id: 44358adbe2cd2cb8ad8e11df4ffd5ba620af823e
prerequisite-patch-id: 1196344837f7121f86b9e64b1088490c078e0daf
prerequisite-change-id: 20260826-extended-mapping-9b08b0c3108d:v2
prerequisite-patch-id: 623ce2b8bb3c3109e8725b5c6da321c5319b2845
prerequisite-patch-id: 507349e8804b8b4ec2afb32f0bfe887ea0988e1e
prerequisite-patch-id: fad218522e72b993815db4b91d4a3fb69b1107c8
prerequisite-patch-id: 918c24e26e0bbcedc4ae2c73d80b9ad3854823aa

Best regards,
--  
Anandu Krishnan E <anandu.e@oss.qualcomm.com>

