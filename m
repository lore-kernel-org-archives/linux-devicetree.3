Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004604;
	b=JntIXUgU/fdh1qh0cczR85RedCazN8jNjnR8CsuYdove0ZuQkrrfMFIH29CljNmSdQk9
	 b3TD0TNDjSIJ4SkUjNEo0pTrjeME+OFGMzOdkAX30pUm/S/C0GCBAGvfnTEbdN4dEJuGS
	 mDQe2CCNfF4c5swKET01xhv0QQVfSqzC4HGlcO55XpGE/rouINwOejHVlzqYP6UPTMIxG
	 OWiijGDA0BCWh3BuajldfLqGRF85u8sqtCfNmZyI56Jc2fw7DRcrcB6mL6M1QYtX+xKPj
	 YLE37RLmMHV/kvwKf6390FdQF3a4HqDhSEqd+nfOMoKRYzN523QPx0HnEx4R+hJHMlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004604;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Q0/yRiaeRp+9y8JxGCLqJv8RjjZf0imYezML9sFredA=;
	b=Sf2yd70bfnrYANV0vEKKTRf/vP2Fm61gu7pXV0oshzop3xKvcuOvf8712FCDu2eUDDrE
	 oDf08gRc2aAujR95bqrE8py7KOfbto/hy49sFQbv8WWv8zj6fGVFhpoP6TWBi/dhLXBKV
	 j27LHFeEb6ecSfzOEb/ZB55VpuDDe6Yh7CXc15r1HXI7XDYy2p9FAYHheH4y3XWvv98nj
	 iD84FCibKyUJazysVWu3Vrphs32GF5ROQRQTDuabBVfDoZq7LhJBIvxzOktx4sQWpUJtj
	 x9zjr+RkIWmG01cc/IHQay9RshtYzCAowHvsgGNgOG8owQTc3AqqX1bAe2COnAirafw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZT2i9dPe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=idnkkqpp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D81D606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D81D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZT2i9dPe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=idnkkqpp
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41D3X3122888
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q0/yRiaeRp+9y8JxGCLqJv8RjjZf0imYezML9sFredA=; b=ZT2i9dPexBegngi3
	l3yDF8X4VLZhnK5p/yeSBbEBVidvogtbyaRwEpq3W+JYf4maX2EWfFbQ91Ky8JKI
	DngGYS9flOY8oQ89G93dM8YyMT++ky+9QQPKrQjZ0xNQmoP4UYGWRED3JbBzcYMa
	OpfX0hiHspElGi3z4djv3kCR/2dQqXpK9lacjP8NdfaoacTEKqLCij+QjWAGbyEL
	rxfOCKehvNNAigaJUfiy7nWpW45izbkaMhGxgrpL7XUOwYWr5ZYv+zONHh6bYoon
	RkBQm1l1eu2lFN/nTp4YM3pkdihIeeJoe+LOFUJb8MlR62Rl1llS85b603C1Yi91
	Kd4LfQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp0yq4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:23 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-375bac6bd21so1637211eec.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:43:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004602; x=1798609402; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q0/yRiaeRp+9y8JxGCLqJv8RjjZf0imYezML9sFredA=;
        b=idnkkqppAtygpbT1DV8a97mHPaZqnLWZxB3fF5j+zqphjNo1dzKPefEb+YvDraR6yy
         wFACfC2duehPu5ueYgyeuuIqAH8lPH3IU2FMLon0ZxpGpeNNjOYPFtVmp9EnIS3CeQb/
         v2JqkrX8QiBEHdaFju4rLe+fkMiuFrcGvyn9g+KPgb2+nvLj5mOiUaPJ39gTJmWjLF9D
         qCAsnR0m2JL8i28t6pldVXGR5PSQjpGX41rafMgrzp5d+tpmXuigTXaycm8DDMQsTCT6
         X87AtYeGX0wZglkY+t+fCjEBYyPdsUnDPeACAlHSGBprMVocp82cUfIeu1N4rVTgSCu2
         Q5Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004602; x=1798609402;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q0/yRiaeRp+9y8JxGCLqJv8RjjZf0imYezML9sFredA=;
        b=lm5VRpaBBno6Di7IItHbaS7rO/nG0FhjwBDBxKo5YvaD8U7MP9lgKpR1UoI9BDIgkD
         hFpkkT+HNh9s25GH3UDGU/pdLdKVIS86q0lx3KGkNbYWdFZyq3GwxFMixEUcPgagTQdn
         G4X/USEpuKIm7+zfhp/hTS1mqKyRyDoztww4oY5Hr8vBx4sIj+N0jlIasd/X7u4rCEiW
         oixbki3fMLExyZu2nmeQfE/mp7/C3gXVEvVf6WO3FzPhtjsQdoHaxOsDVtfQmeh/Y61w
         62W/CjAaw09Hvds764hc6tCpjt0Jv0zVhxv4ZC/TK/uNTo6yTzN9ZR9eLTUB/VODDrsY
         NLRw==
X-Forwarded-Encrypted: i=1; AL+hErFXNIGQxhLC8SX+kF3Y/StnzHkwJ00cQ7qOcxgQV1rIFdlSWO65kvXNmz8N5ucuj+X9K/XSPSNMIHpc@vger.kernel.org
X-Gm-Message-State: AB4q+uFqpYQ1ZnLbBOzfIzpCwzZISOA8wDhx8AYI9dBNhOYq/3TUQ87j
	RW/XasFNlnp/K4c0pDFCDPDiIo9pUVyMR2L8hSoN4U4Y64Y8gxBEMTy+OJJNxSLUKXDzrHVJwG8
	QmOPOZcADw6fS1Pwc3/mwAHr0s4oD6dGZloZ6sCfLlKwKZVHX7fX+Ua5KMRsKDdxd
X-Gm-Gg: AZFdTZdL+6flZfs3W0vy9C9QDtB5J6yWF+jj86w4VpAyr5nTujio4KRdOE25U8KyLBx
	T8trhOydu4T8o7Ub44YvDkDEyw75ROhkUNXhF4h7mVWGnyDG6krhgBmHFaeWcKKRwlbaPp77Sfs
	+uNbXXxlhxh3WceQSTPYtQHRXUNIbelZcxEmHb2TiPdqFsf3q5//JwCXtttn8axmTzvkflxbnl6
	1W5IJ2Kc1UqFzN0W9pnDzSXOAfLXSnZlX9S+AH2QDk10uW0x5h2xU2RycEzFN0utxG+mGny4WGf
	fPn27oD+CxKSV14kdyo2Fh0+INjmklixjhPTNFnZCzOm1Yvj9Xh1JWRJrU6ob98TBYfR2wf27vN
	/8D2LTUxXtg7pHrL9xxNim/0LcNm3mfFsb/rWS9x0+HuGEUuPuqpezeFn4CAtbEMmkHV/SR7Ezz
	7ZYoicAZzQgufxxKbjJEs=
X-Received: by 2002:a05:7300:a202:b0:38a:c2d4:6025 with SMTP id 5a478bee46e88-38ad4a71408mr5546289eec.7.1798004602002;
        Tue, 22 Dec 2026 21:43:22 -0800 (PST)
X-Received: by 2002:a05:7300:a202:b0:38a:c2d4:6025 with SMTP id 5a478bee46e88-38ad4a71408mr5546252eec.7.1798004601468;
        Tue, 22 Dec 2026 21:43:21 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.43.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:21 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:12:52 +0530
Subject: [PATCH 07/22] arm64: dts: qcom: sm8350: Add OPP tables for PCIe
 controllers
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
Message-Id: <20261223-qcom_pcie_opp-v1-7-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
In-Reply-To: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, mani@kernel.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=3576;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=B6PkwJ2kNiHSad/zwZKaKXTlnElRqEgaY/Q/lzV5/dw=;
 b=exZzb4k4iT+IDE/YQ8K4XK9s3MsuOevZQgQbva3Q5W9ZaQ/z6aziN11luWegoxmIlXDNDTJ2X
 TC0nUy0FD1NA2VuhruUYVuNxEMcjwtxzvNOMchHW1U8A2iKyw3V7Vyf
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2b5f7b cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=qQkGquXN9PvF_GGjQ98A:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: Kk4DblGRZGqnLRq8-TmenFBRlFhNadJj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX/3RH0S0gEKw0
 0wR+MeMIMarfqIDmgXQwu1mN//9feBGOh7oN1wY0NK6dTQcRfXiyAwrtf1YHfxVutkjHkCv9Jx3
 Zgls6n0c4khGUjEsWR7RXnFLGij2hMg=
X-Proofpoint-ORIG-GUID: Kk4DblGRZGqnLRq8-TmenFBRlFhNadJj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX+oTOvMgVyVq+
 JDszrRfx3nw7THLISgy9/nMJWLYWlf8J36RoyaNVO9+ZFdD3IcF/yBbgIaeTJy6gWVmq/u72L6e
 C4X0braix6k62Uf8cmuyLfu7r5h2Vd0zM5rQMsinFFoe84rfAl+IIHsMD8ZMhBTXf0Jbk4f56hS
 Hhz0vThR3Mm1GBlCbpmvIlYxoLJnQDbVpxeL2zRZcQeMWhfj9ttg5X/uyR5uMExDRnQXCW3vL9U
 TnIGRpZI6E8/vNjbuxrQBLMejytdfCyo1ufV11sfnk8dC2wDjvu3B/m9cSBkZhCw2D+V7lDXsC7
 3BNn6rrWIBsPncYnmeJAgLdLYm/ZPWXuwrEVgN+5Zt13DSUxGUB4DvRDhJsKDZlVfqw0rSZZ/EI
 eYtK5/r2Sh5n1eM9vC1JT+4khVbZdZ11jLc9Mtnx0siG5J2QhrFsFOb9m4dp6WrPLL2gZ4ntmTE
 0w+zvFQgkNaM/JxWzoA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230020

Add Operating Performance Points (OPP) tables for the PCIe controllers
on SM8350 to describe the supported link speeds and widths along with
their corresponding power domain performance states and interconnect
bandwidth requirements.

These tables allow the PCIe controllers to scale their power and
interconnect bandwidth requirements based on the negotiated link speed
and width.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8350.dtsi | 84 ++++++++++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8350.dtsi b/arch/arm64/boot/dts/qcom/sm8350.dtsi
index 73b6b8d2d8ee..0e06095c4e24 100644
--- a/arch/arm64/boot/dts/qcom/sm8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8350.dtsi
@@ -1528,6 +1528,8 @@ pcie0: pcie@1c00000 {
 			bus-range = <0x00 0xff>;
 			num-lanes = <1>;
 
+			operating-points-v2 = <&pcie0_opp_table>;
+
 			#address-cells = <3>;
 			#size-cells = <2>;
 
@@ -1595,6 +1597,34 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 
 			status = "disabled";
 
+			pcie0_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
+					opp-hz = /bits/ 64 <2500000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
+				};
+
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
+					opp-hz = /bits/ 64 <8000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcie0_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;
@@ -1645,6 +1675,8 @@ pcie1: pcie@1c08000 {
 			bus-range = <0x00 0xff>;
 			num-lanes = <2>;
 
+			operating-points-v2 = <&pcie1_opp_table>;
+
 			#address-cells = <3>;
 			#size-cells = <2>;
 
@@ -1710,6 +1742,58 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 
 			status = "disabled";
 
+			pcie1_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
+					opp-hz = /bits/ 64 <2500000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
+				};
+
+				/* 2.5 GT/s x2 */
+				opp-5000000-1 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <1>;
+				};
+
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+
+				/* 5.0 GT/s x2 */
+				opp-10000000-2 {
+					opp-hz = /bits/ 64 <10000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <1000000 1>;
+					opp-level = <2>;
+				};
+
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
+					opp-hz = /bits/ 64 <8000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcie1_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;

-- 
2.34.1

