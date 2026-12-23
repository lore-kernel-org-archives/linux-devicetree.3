Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004597;
	b=4clmb6d5RUUXd+2OZdHgIOYpxfWuNyYqq2ddJUH9r2HQMmwyuXoMZbyi+TXP+WVP24aR
	 yddztqUQV1fLP0eGFD1NtHem65DA7BKqqYZI8pW8nBQJOKdKnIGfm8GOjdx+j8XFTWsVy
	 xabqAKB0cobpL478JmutJD3ukCoCgTTALIDnUuE06azhsKwBRvKiDof7BJRdDMGs1e9dC
	 E0Xr3EN2I0X/lFkdpOXj8NAnPpK8NFk5GLGHNTVFz7e+4sqPf64O4deF/drheQwlcH0ho
	 Ez18rXnOD32PQvZ4+nppSqcXLNNMlLPGzptT0O1FADZqhNhnb1YCZ9U30he3BlE2d6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004597;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BdVpU5qO/rn+V06DBQkz+6WJtNmiTWiLxe9oifsCnjs=;
	b=WTj3Qo/lkO8Y7Ed9wzxASnIUE54TS/4P+WATg1Bki/hWQ9lY4E5WHJGaJuvLSFJ6e4vW
	 se9wLL4kOhWczuKTAS249Y0VAjlpzuCpEOKVHufXYHMSBLv8rFQyCHm/HLb6SPYfOB3/p
	 UffqkWJ0CKdM6eUdgGC/choJ++9AgUU/g96Ojey7Rn0lSRSXj4vMgkoE5kLdo63XttVZP
	 tMzZtsH6EwB0TWs3rWYE8cnqxFJkDPrNXRd2V/Ct1p9QsZZoIki1fsA2/3k+wTUdJBjp6
	 SGy7ICEq0DIFa16wrdAS3ZgKY/QdJdkr+uS2aiPPle40rY/iXX7zGz+ERUZwf6dMruw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V8xBDW4u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EnTUHNOe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D437B606A334
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D437B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V8xBDW4u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EnTUHNOe
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41nPQ1116816
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BdVpU5qO/rn+V06DBQkz+6WJtNmiTWiLxe9oifsCnjs=; b=V8xBDW4ugiS9IAQg
	Lh5q711LziraFk5iGNog0rE9WjHoOOJwGSZpWnn3w2Iq0ifSRfD9eBQ8DpE6RS5R
	hVRsE5JP5sGJ3NLax1hl49XJm670I5GQdrP0QaY/CuqkOw/UxjjqhFc3M7lSfS3k
	GRWf54RV0O9KiVh5eFtwdQvi3FUUuDKXS1a27e1hCnAYI06xCt7umYqEfDFe8nVQ
	alY/sILcViVVH0C7zwlcw/gAbHm9Vkn+wC0zWwOGVibPg1bTDfKETUjm/BJ4QUD2
	3L12lTbjL2k4sul1XaeFjDKyhJYnntxuPGkMXyHT3xXVhBO5SKUMb6Dg/eT1kDma
	mOViHA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb2pk5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:15 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-375bac6bd21so1637130eec.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:43:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004595; x=1798609395; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BdVpU5qO/rn+V06DBQkz+6WJtNmiTWiLxe9oifsCnjs=;
        b=EnTUHNOe0qbVkbpxmtGt+yFMO91QewwQX1bmfdz95t2xPfU72ppkk69j+5lRDXnhgI
         EhCnB6y8Uu4YgRgcOq6n9aVYjRfPy5m3uAcDj60iHfhZoqgdHikNkpeh52uNDHMJWBLL
         LupRplMhnrv0/74M+XfBrPwASDFQQbar2YdzEplwO1yWL02tmUlRA6/+NRln6KiHwMaP
         GQBPmYzWannH16I653LrAU48zznakW1aIoug9qjMycCoN9slvywziM2Us/Aob7UBexoD
         K9NAJ2hhJBx7w/AzqSz4vfsfVIhiJ3d2Mogedfdk/wx6pcGOqKcnkpiQIxq5C+erC2+e
         Skqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004595; x=1798609395;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BdVpU5qO/rn+V06DBQkz+6WJtNmiTWiLxe9oifsCnjs=;
        b=KdGUceWTXR41uR/h4pxfK7BMuth5WIGFpqQARdr1rlIJuH5E6jfZZ3oh2TmGOHla8Z
         9nOERf6GPX6vn197sv6gdRZxzHEMmJYLQLATY5FMwvXx4SVYzm2qJG7aWj1FJUYarzlY
         gNSgkHF8Tv6B0Rt6FpAINaMY+6bd6Mjbmo6+XrdCn1FL++LcCqrVAe1cl6c6rrW3E6MV
         l495LoMYTNAhlCjvzUTRvTJSTGm8D5Gwxeyn+UotQUAw02myeAhQlEWhJ9pr4N+JpqfL
         gqf503OdS6FqAkGH9plKYi36y8KnJ14sawZRQHhUmTudFkwTEE58sWF92dSuGVBiNnte
         6hrg==
X-Forwarded-Encrypted: i=1; AL+hErEWYFpjzCz3m7tWok6LomVHM7neqmt/oLSUtPxawHSX9M1TmyNIgaeKSSfgJwQG1pgAxMMzzlcU5nav@vger.kernel.org
X-Gm-Message-State: AB4q+uFe90FirF6vlAIX0aS6fI9PoaSa/mFoRzWG8CuUBt2EeWPFsWJ4
	56doJxKjGZzt5/+bES7f0xVaH9LIWKDF47jH6W3AkO423D5dsRS6XnmBi69PKsc5106MjOe/eWk
	pJGnXlTJg8yxKVx+mrpFq4Myea4tDVN6X9/1igC6maeJXFtxuewpAGWr9/nVo8GFq
X-Gm-Gg: AZFdTZfBDORHV3hxLOPc/8XsmX5+bf8OPt8Q8SlnEQsZE1oofe48rHub18PpFOsIoCV
	J03LqoFxT/z0HnB0BX5Z7zSfDt1qyCq/xds7Ln9OAKKaG2c0nsEzo3wfOJ+DHfY7ewFGDZjNoIO
	ZDxyWpRcXajFGdHvfilU/M+2LcMwal4QlPydl7YCa5vnedGSMXywFbhfdaHWPwcuWmtLE7+/zCd
	aG1Ra8KpQU8goWXWiEEb/2Qq1MPVpOR8ngh3b7jHxtOePFl9tTHktvMAvFCsMtO1pIDKvkdf+52
	Bd9Jnl4yqHF/lIqocE+FmNNcmq3XxLWH6xzGGsfgBFJslm7NOH+zs/oLRA9ASwnAY6gIioxPlQU
	iGP9DOkBW+OjWkB3ZEQ6QjJEAKYWYxo4zrWUE9Zo1IyYPeQqjdyPdxHB3bbME1HOzzwyc7dJhl6
	m8IY9N9z1MbOeGmRYBkpM=
X-Received: by 2002:a05:7301:607:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38b27a6d4e2mr6772868eec.11.1798004594534;
        Tue, 22 Dec 2026 21:43:14 -0800 (PST)
X-Received: by 2002:a05:7301:607:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38b27a6d4e2mr6772822eec.11.1798004593925;
        Tue, 22 Dec 2026 21:43:13 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.43.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:13 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:12:50 +0530
Subject: [PATCH 05/22] arm64: dts: qcom: sm8250: Add OPP tables for PCIe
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
Message-Id: <20261223-qcom_pcie_opp-v1-5-972210baf487@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=5234;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=DWhTEQbvjtpS4oXa7maespDdGxWwVLGFTKEmecv37fU=;
 b=0k5CM53YVl9foHrjHaRMd1faN9ajX5mjKb+RC6E1RQChKKeiFSgW/3REvL34ThFA6Z9p8y4Zp
 Usz8mqPeU6hDc7hg6uo2ZJGOefq8pk40u7sTQQ7jpYKw93qyCuos77x
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: 2LXCpuq88Niwh5uBWwmye2nzPoB5noRT
X-Proofpoint-ORIG-GUID: 2LXCpuq88Niwh5uBWwmye2nzPoB5noRT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX2MliMu1OdGWf
 S15/6X5kCE5OS4otv9UF7Pp49J3HLLyuNUr+buTnFcQJdLcGKnMPm5DpMt7h4dLamqZsM5dhePA
 CkP0pCJbIdOLqC0NEMqKjJuBqd0T2rk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX9R9NoEqv3qws
 G2XBgNmDyfqzzNbG64J8WiH97PP46CLYa873rGEcOuo6nDKnW1w3YkIUMpRDbFYFLQ03dfT+oMo
 1xWchs3Vs6yyAxqkIUyRBjv5ZoPETFB4AuTl36ifk875N3oOl1LTyni+8Ptugbfqx/Na/oYSoPV
 p3rNomVnh1Cw9iHxDdACFciztr5DuSbT4AKIU73K3oafZ/knmObKuG8bxAp5Pt4fSC0mWNDohwy
 GZp7uoh9L5mQLmm6LtLnczQGX8f3huJDBGHw0DNdzbRyfM6HRFEfc6W4W5HoS1G5HU3sRVDUB8f
 pyBnwz701Tgep0fND2vnYgPVFbdX5/VFBksvxtf+O1j+4SWQ8qe1GR8ogCCJ3ET0RoWdggn5VZB
 6VrJgnAl5Z12/s1d9eDVhmTWF9ZOGqYxkBhWosG81ye3NCIPFAF6iuphuNrjnFKXryCbdofp0Bh
 KxEKxHFbeActFBt+4sg==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2b5f73 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=hNZP5i6h11z2s_4BSHIA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230020

Add Operating Performance Points (OPP) tables for the PCIe controllers
on SM8250 to describe the supported link speeds and widths along with
their corresponding power domain performance states and interconnect
bandwidth requirements.

These tables allow the PCIe controllers to scale their power and
interconnect bandwidth requirements based on the negotiated link speed
and width.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 138 +++++++++++++++++++++++++++++++++++
 1 file changed, 138 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index 28101b7c68a4..180a2b4328ef 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -2152,6 +2152,8 @@ pcie0: pcie@1c00000 {
 			bus-range = <0x00 0xff>;
 			num-lanes = <1>;
 
+			operating-points-v2 = <&pcie0_opp_table>;
+
 			#address-cells = <3>;
 			#size-cells = <2>;
 
@@ -2221,6 +2223,34 @@ &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
 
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
 			pcieport0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;
@@ -2279,6 +2309,8 @@ pcie1: pcie@1c08000 {
 			bus-range = <0x00 0xff>;
 			num-lanes = <2>;
 
+			operating-points-v2 = <&pcie1_opp_table>;
+
 			#address-cells = <3>;
 			#size-cells = <2>;
 
@@ -2353,6 +2385,58 @@ &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
 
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
 			pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;
@@ -2411,6 +2495,8 @@ pcie2: pcie@1c10000 {
 			bus-range = <0x00 0xff>;
 			num-lanes = <2>;
 
+			operating-points-v2 = <&pcie2_opp_table>;
+
 			#address-cells = <3>;
 			#size-cells = <2>;
 
@@ -2485,6 +2571,58 @@ &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
 
 			status = "disabled";
 
+			pcie2_opp_table: opp-table {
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
 			pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;

-- 
2.34.1

