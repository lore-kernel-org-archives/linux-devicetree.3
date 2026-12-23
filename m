Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004619;
	b=3w2epzTdtDEIuQ7wcFCZ3y2KRJ7PX80887Gsw91KC2WMSF+Li0UrBAPwtShOLJVM7TxT
	 VDf4lSb77D3D+OfO4r4G61Vb/VtlCnMhL0vvxHoQs6NFABHWlizBAbKbFpgcZmS1AH/I+
	 g5Osbc1qDZ5z53pcrv/MNtwSfnY/xyK+mEuscvFwKS/NK2MqfjVy1nTZa+L4la2wihxRl
	 +xmX8CDtDVoIriNrMLMbtbzAAQJOp9FBQJnp6F664biPZV4e32vedX7hfJ1lBboF8N7uD
	 CtCP+HCd05AGr5dr9yG6maGrF+Zo1jyHCjGbb9okanjzVD7CV3xBHz8dC/+mrud/rKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OFhdcfXcuw4hFQR3BK71piGtaOQ+myiCM6L97bdhtxU=;
	b=H8zl2SXOERNAFKpAi2NFuY+TpZrsbUHpSJ5vu6DwkkPYxMhquElbspEiqNEROZHAJSPl
	 Y7KU6/KHhIZLhECgUDC1UEfb0xGiXeEbDFRFJ6Pfee5M08cHqEIlnu/+V1755cQ246ofz
	 wGRbEVY9tscvijYeMWEmyau6qL6buQs4P3tmR3FAsYqdYmT0YImEdHMb+EfbzECtgc26Y
	 5zVkTW6EcGeR5FURbmhzEjO+ZFtjN8HxxKtWQsq9qMuayy9icBrooPSXyq8o+/cKT+95a
	 afZMtqgd7/chozZnPkwWdIwPDBD6ou9laauMdwL6uwp84ED5QwuNLeN3ynAzoL0WX3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ht9H7hix;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Fv/P5YvM";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8FF3606A333
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8FF3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ht9H7hix;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fv/P5YvM
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41QGB2528447
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OFhdcfXcuw4hFQR3BK71piGtaOQ+myiCM6L97bdhtxU=; b=ht9H7hixtV4FomJl
	74wTaE6aNhH9Jfz1IqSndv5iJwmfaQY+lSvFV2pjRFT6L0krfmrS+ih1QbaW7LQv
	RwC+nD11obaAu2Zau1krPTJFHbCnzkSm8+qQ7nyTQ1t3xkIxmC98Xt5qLWEALYSr
	6pPOj0yfrOBCykxcLoeGjTEi0b8WcFDTHTzJh4uHgGlPxJG49S2J2H5yCZX8Qx7a
	5Bk/hF2WhtNX7RUfJLx+w5Qx9uFwIp61nr9YSrgzBLycLU7jcX1EsjGjZTiO1Oa4
	tNzbcq4cWdNMkqDkS1um4UvCuLA81MPMUXD4F7FSDn5jij6sIoOYZrAc5e67v8GU
	KbuwLQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr0dufnj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:38 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aae88a7b5so4871668eec.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004617; x=1798609417; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OFhdcfXcuw4hFQR3BK71piGtaOQ+myiCM6L97bdhtxU=;
        b=Fv/P5YvM5/lmakj1PydU9/hHpDbx41Bevp/TeBKKbH5OGa73E9padohVuF/2U3vhTa
         OZoQi1lOtmWte9LmityBnm1pbMIO/ukkWoT5yiXt8EeOI9zHIVvfFD/voonI4ZcJ7Xoi
         oBp2VOLvecuOIeidzvtV75vuRN4Ob2rPXRNCx+VkXQripEXyO21YnbTueHvUV/ISHNvV
         1rW7BzZQC3+4qMpMRg6ZTL/qt96YsDOhGLHe7XjHRlOkQGU2/LI1DtLdEfOdyOZmFrSc
         aArB5P2m4oNVXSA6gNqNTkLkbiSO4UJ1SqrfE22liJhvHiQ8qtKwAoZ5HXbJpPcNFwJX
         pt6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004617; x=1798609417;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OFhdcfXcuw4hFQR3BK71piGtaOQ+myiCM6L97bdhtxU=;
        b=Q70j0eVLnVbCQneBtF97kBeu2KzGELpnGOOeeJcLwgfMbWEAi0fC2uMHmOZ86I5Lg7
         6IkdEgQo3y7I72pCwdIbg/uLaU5nYovnxXhdCnU8oEyiox8IUoGfZ76YExSfvtG2nF67
         ddwRUhr10ij9m8ru8MJ37oPk9+ws5l2wZIO53Gfj9TrcWYjG697RLx/BVG2WSGd0kgjv
         seMXqK0AC4scwBDtTLgQRqFaZl56eqYMPuVQnn9XE5cb0fwpcIev2PZHx2l5PoyOGxDJ
         8ju1npKtkL5fjSsNmN/O7mwNgxJmoXJCs84TKatixEinMuF8NiYxJQndkNUeahE6OKh5
         TAsw==
X-Forwarded-Encrypted: i=1; AL+hErFGPsBNuQ+37DvYWbwU6tN0Z07SEM8NJKrrO13WqzcGxPBxRAknojsOr/UqsL5at34wBoJmf8jGRXWY@vger.kernel.org
X-Gm-Message-State: AB4q+uGngbGnGhgreyoPnJYPW+uQqHLF4SzMuSXzSbwT1ubTjt+26zVq
	hNeOuWQMA+H6wUZXB6gUxp2rHFww+0a1UeylQrj3H/CcXdfwPakGIAsEr68J24FerRKGk2opqE9
	TbabIwRNKqkCoBjs6807b6Y2rkqkgzN0QxQpuAh1+8ZGD/Tw/F7T+Rw/D0DXS+RiC
X-Gm-Gg: AZFdTZekogADHxwVkmJgqGM0pCazRs5+pLpX4zIuFSA1o4QIQ1ew6kJIT+lGZl+IApv
	QvgIQQ0v9FN1wOch/FrA0ScKUX14OF5V1XPtMBfThyVdEsp7qlR4ZwFiZfVexSz1O94V/zguKm/
	dzWrt4UYTBdxY9crJdXrMWcvx3yJgiU4SrYJ3nxQA3WncgFhHOAeHdzgqMyMPjOtq6mFsBnsKiN
	Rl3coNH0AaUXOR2AohNihHSRMlwFFCUUwv35A26/gKCBv1xAsgm7AtBmpLWMNkHiiPMd1mhNbig
	R+wkQp3lD3Z7bc/Tzznp+ZMkukrjoZdxwPok2ntLrj99uBUuGRsKLALnPzytvEw0E9NXMF5tSGg
	Yu7BYip/5YEIhfjhcYH6pRk1hZDOVKJhN6U1Jw2DpHPLvBf7gX/859rtGqwa0ft4BHTejt9PDsk
	GEH1+jMRzsvfI9rDhc9dM=
X-Received: by 2002:a05:7300:2302:b0:377:678:2309 with SMTP id 5a478bee46e88-38b2790fa5fmr5907359eec.15.1798004617359;
        Tue, 22 Dec 2026 21:43:37 -0800 (PST)
X-Received: by 2002:a05:7300:2302:b0:377:678:2309 with SMTP id 5a478bee46e88-38b2790fa5fmr5907321eec.15.1798004616774;
        Tue, 22 Dec 2026 21:43:36 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.43.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:36 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:12:56 +0530
Subject: [PATCH 11/22] arm64: dts: qcom: monaco: Use per-data-rate PCIe OPP
 entries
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
Message-Id: <20261223-qcom_pcie_opp-v1-11-972210baf487@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=5728;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=BRCDs2eSH49eKFPHEjvXYWbDolQ/oQvrZ6DGkwP53o4=;
 b=yXatrzQCmkjwB/7h7FpJo4qBbG50dAtS36m79y/IFp7G97h6EczqsBln2YXu0DNBKvafOWIaA
 LYWaVCrBXbXDItsNxoK1COT0joBvKq7KExU4BsZMspgWMHMjRFyEo7J
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: TWf3xfDFLsSPtRYAPL09iBzrus2U6ADq
X-Authority-Analysis: v=2.4 cv=Lq0HWXdc c=1 sm=1 tr=0 ts=6b2b5f8a cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=hNZP5i6h11z2s_4BSHIA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: TWf3xfDFLsSPtRYAPL09iBzrus2U6ADq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX7dPhXON6bQff
 jPFnlccMeCI2f9ol5NE5XnBjcJ/aPSgpmMR/8EiDlBpCRuV9anNc2PJr5she9fbP5mj6iLDu4x6
 LSJzOCdx4wNxfek++k2sfieyqNTTbd4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX+1DGLMd/U06J
 9auq6Dy8pX90/Z6zxh1Mf95hJsZd8kBQzPySGcuQVGFxkE48rMnLYzKHQM8xEP+eHY52N14mapu
 Gw5erWOhsNwca/wBkZNHU0Rl3OjAv28qawPAIH3SZuPpNykxU60kk9Lnu7Ye6zAYGFAjtAlVKrk
 SUsWskXNNT3YXcv1thFCwY3tJvYQO3FHu9+jSk1Q8apQI7UL6ZQDQPdEpFU7qnppVPIl3ZrITte
 2cOX1sIVhP4JJAq6xcWmgW2mquFYtXGboTJ/nRpoHDCr0DuNK2xk6cPPHXzs1RxwmxKpR7VCMAk
 /GJpaNNd67NNK6GqTx/jJcQtG/nirDPurZFWVlpNKPbtCO8Ysw76zaK7mqO/sGlF/M1Xf2uOHva
 8MfYfCJFTa5FjN2DG9tWsqJlraGneaQSVmryjyBOR4FLQARQwN7033fuBhLRlljShUueX89MfLu
 KagCSdC2P5Ly2L9MqNQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

Split the shared PCIe OPP entries on Monaco so that each link speed and
width has its own entry, with opp-level set to the PCIe data rate.

This allows the driver to look up the entry by data rate and apply the
power domain performance state for each speed. The voted performance
states are unchanged.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 118 ++++++++++++++++++++++++++---------
 1 file changed, 90 insertions(+), 28 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index 35fbee63d4c6..917de20a5793 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -2350,46 +2350,68 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 			pcie0_opp_table: opp-table {
 				compatible = "operating-points-v2";
 
-				/* GEN 1 x1 */
-				opp-2500000 {
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
 					opp-hz = /bits/ 64 <2500000>;
 					required-opps = <&rpmhpd_opp_svs_l1>;
 					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
 				};
 
-				/* GEN 1 x2 and GEN 2 x1 */
-				opp-5000000 {
+				/* 2.5 GT/s x2 */
+				opp-5000000-1 {
 					opp-hz = /bits/ 64 <5000000>;
 					required-opps = <&rpmhpd_opp_svs_l1>;
 					opp-peak-kBps = <500000 1>;
+					opp-level = <1>;
 				};
 
-				/* GEN 2 x2 */
-				opp-10000000 {
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+
+				/* 5.0 GT/s x2 */
+				opp-10000000-2 {
 					opp-hz = /bits/ 64 <10000000>;
 					required-opps = <&rpmhpd_opp_svs_l1>;
 					opp-peak-kBps = <1000000 1>;
+					opp-level = <2>;
 				};
 
-				/* GEN 3 x1 */
-				opp-8000000 {
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
 					opp-hz = /bits/ 64 <8000000>;
 					required-opps = <&rpmhpd_opp_svs_l1>;
 					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
 				};
 
-				/* GEN 3 x2 and GEN 4 x1 */
-				opp-16000000 {
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
 					opp-hz = /bits/ 64 <16000000>;
 					required-opps = <&rpmhpd_opp_nom>;
 					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
 				};
 
-				/* GEN 4 x2 */
-				opp-32000000 {
+				/* 16.0 GT/s x1 */
+				opp-16000000-4 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <4>;
+				};
+
+				/* 16.0 GT/s x2 */
+				opp-32000000-4 {
 					opp-hz = /bits/ 64 <32000000>;
 					required-opps = <&rpmhpd_opp_nom>;
 					opp-peak-kBps = <3938000 1>;
+					opp-level = <4>;
 				};
 			};
 
@@ -2528,60 +2550,100 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 			pcie1_opp_table: opp-table {
 				compatible = "operating-points-v2";
 
-				/* GEN 1 x1 */
-				opp-2500000 {
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
 					opp-hz = /bits/ 64 <2500000>;
 					required-opps = <&rpmhpd_opp_svs_l1>;
 					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
+				};
+
+				/* 2.5 GT/s x2 */
+				opp-5000000-1 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <1>;
 				};
 
-				/* GEN 1 x2 and GEN 2 x1 */
-				opp-5000000 {
+				/* 2.5 GT/s x4 */
+				opp-10000000-1 {
+					opp-hz = /bits/ 64 <10000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <1000000 1>;
+					opp-level = <1>;
+				};
+
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
 					opp-hz = /bits/ 64 <5000000>;
 					required-opps = <&rpmhpd_opp_svs_l1>;
 					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
 				};
 
-				/* GEN 1 x4 and GEN 2 x2 */
-				opp-10000000 {
+				/* 5.0 GT/s x2 */
+				opp-10000000-2 {
 					opp-hz = /bits/ 64 <10000000>;
 					required-opps = <&rpmhpd_opp_svs_l1>;
 					opp-peak-kBps = <1000000 1>;
+					opp-level = <2>;
 				};
 
-				/* GEN 2 x4 */
-				opp-20000000 {
+				/* 5.0 GT/s x4 */
+				opp-20000000-2 {
 					opp-hz = /bits/ 64 <20000000>;
 					required-opps = <&rpmhpd_opp_low_svs>;
 					opp-peak-kBps = <2000000 1>;
+					opp-level = <2>;
 				};
 
-				/* GEN 3 x1 */
-				opp-8000000 {
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
 					opp-hz = /bits/ 64 <8000000>;
 					required-opps = <&rpmhpd_opp_svs_l1>;
 					opp-peak-kBps = <984500 1>;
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
+
+				/* 8.0 GT/s x4 */
+				opp-32000000-3 {
+					opp-hz = /bits/ 64 <32000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <3938000 1>;
+					opp-level = <3>;
 				};
 
-				/* GEN 3 x2 and GEN 4 x1 */
-				opp-16000000 {
+				/* 16.0 GT/s x1 */
+				opp-16000000-4 {
 					opp-hz = /bits/ 64 <16000000>;
 					required-opps = <&rpmhpd_opp_nom>;
 					opp-peak-kBps = <1969000 1>;
+					opp-level = <4>;
 				};
 
-				/* GEN 3 x4 and GEN 4 x2 */
-				opp-32000000 {
+				/* 16.0 GT/s x2 */
+				opp-32000000-4 {
 					opp-hz = /bits/ 64 <32000000>;
 					required-opps = <&rpmhpd_opp_nom>;
 					opp-peak-kBps = <3938000 1>;
+					opp-level = <4>;
 				};
 
-				/* GEN 4 x4 */
-				opp-64000000 {
+				/* 16.0 GT/s x4 */
+				opp-64000000-4 {
 					opp-hz = /bits/ 64 <64000000>;
 					required-opps = <&rpmhpd_opp_nom>;
 					opp-peak-kBps = <7876000 1>;
+					opp-level = <4>;
 				};
 			};
 

-- 
2.34.1

