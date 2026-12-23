Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004627;
	b=mhgPlhB+aXtuNvOZaVGzzzcm1U6QbDVtSi2iQitqzPiUoeZ4tm04gdAOBkVQlXm0oFlF
	 kZYRj1SJHt/e9xubzq50aZAdKzxJ6zboXQNznLSbI0mX7sehq+rI1DVNQB7tyK06okIs7
	 4zyQUw4ZpiJ/RCsExrGF6hfS/eMs8hxCNeyU+wnakkvblwVz3nd9J8v4OvPOIJNGl63Gh
	 qlrPSRnvbhPpxkVXOFU61gCpgNTFdGMRsBRR4Qu6zU/C0xDCdpUBS1J72GX4TNx76oTth
	 S3uSbGlYCW5aslGV6ONhYTYNnMFaAfLsFxpfHCfXK0Vz/GKxky7dGMdrRe3ZnhaomAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004627;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2bOFWYypQwH5Y/sylijKg1f0eDS88cWdaYm2W3EzrC4=;
	b=wMBRQ4m0wsstD5qjexKwOnOcval6adX4ytlsC3ayPEtQPJDq7bTdTGUgAvEsbYjUd23t
	 xNfRRjTbCotJCEpPVQc68wyykopnxpLpDR2GGFeizmkafebHTyKtbvoLhvEHpcnONLIqe
	 iFgh6jICI9Qjh1lyUcbi7VCcpd/IfuE6kqG+FTkXt0G7E8dbqYPvLl9vh3BATXO/b934m
	 r/dFyos8SR/ImPXCThq+se46Kr8vPM1UQhJNPem1BDwXkPDb2K82cSF27NEd2i1IE3/rx
	 35Pg8gTreEs8cLFYE5CyPgiO/oNhlojoXMQS0xbFSKcV2pYU0Jv2ZVJxppzipljveVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7fkuxez;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gfv2glLy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17F5606A334
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F17F5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7fkuxez;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gfv2glLy
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41LxJ4190616
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2bOFWYypQwH5Y/sylijKg1f0eDS88cWdaYm2W3EzrC4=; b=F7fkuxezcXbYitW8
	2yGRdKc0+fzpK/O5gQqYZ5a12PWy4L1bR3nRiDchomMXd8dHpr2meZvJZ3Br81jG
	hw6jq+LcMKiQJI2fbAOgz1xVY7C/mHk+ztzvo9o1ShvqgyY+7p/FOBiXSEtxPip4
	AIXOc+qTSAfQMvIkUo4aDkGfO7iKm28m/LUDyLCivu1B2bcGg0usPyWpohgb1CMO
	aZWK//PRpCaNEreRcTdvsFQAHNOi7ogk7DlMQNggQQZ6gRBMAUffVy1x8cvb1YQQ
	o/qz7I++wMvFFzlQrCcRH+h8K/pYL5ssD81LeEPyzcxwS1aO2mOsjTAy4IDkQVSz
	5nZcCw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqy53hs2x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:46 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38acecf9349so3985967eec.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004626; x=1798609426; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2bOFWYypQwH5Y/sylijKg1f0eDS88cWdaYm2W3EzrC4=;
        b=gfv2glLy+VqSKVapZqMkbBPkeFHC10kNpzTn9mOOLx3pI51goBLN6NEmcG3INFPGKq
         UfPpAC8B26+JBVauHMQJQIzvHxv2kDYG05M9ne+kC3F3gEG7/FxwilSazWgmmzqCjDdy
         cdC3FRXgVazpXHem4jiuiVON9T0ZERiQPEThwB/9yJI4fHNcen9y0oDJT0PTF5xk2ILe
         VIZVql8yRI1zSmKv1XZRwo5v0e+Y8KQvp39fuyGJOmhlYiKMgRvReGoj7jeDIbzXvIIv
         +Pv4TmcaGu3roHppPgQmwtsPIYV32X70rOM9Cpd/nY8ab02skbvAUVS4RPo/75NGf/XH
         H8eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004626; x=1798609426;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2bOFWYypQwH5Y/sylijKg1f0eDS88cWdaYm2W3EzrC4=;
        b=p3iPz2CcKWXg+uRao8h0Ar8XDlzxhr9vWRRPIUcNCEYE5bH2I7hgeGO91JSTH+5eKx
         2dSDMADJjtmC15N62p2TgPFF7D/7VD4HSn4rO6ODSlzAXrLbFP1VPWBrDBftSUXkxFf5
         gxghRidjT7FuEIYh6I0zxBlCZ32X00VFEfDSwQYg/dyIVjBW30dE/ZH2YGZTVkfyxuLO
         a3py6o5ZR4kdpRVoz6oMWCqiIyufMtCMhoBlLomwz0Hqqt5ulF30XP2mV5OLgi1y4weT
         cayoAjuZAQm+gQ5gfxOyVtLKH2xDCg3QdNXVrcIFk3T7ChjhwmbrGfx62JUymp7m5knC
         357g==
X-Forwarded-Encrypted: i=1; AL+hErFoKqsxBlqAokmtC8USL8L8C+iEsUuFVd+CGupeSuR1yaqVoqQ6SiMyV1Zo+jxDtJRlfnDUNHCVaZ6l@vger.kernel.org
X-Gm-Message-State: AB4q+uEZJxnURS2dkaHWnuID/7Ns4pCJbAhjLWrDt/8EBWulmM/cMSZr
	c1+ZzrXtKjxonCi4OTBWt+g+rq/K9UPfSdfOj3yDnBvuE1G1vtimbQLkMkJItVn7nWzI1pgZnuc
	8NVoAOdMuK+YCqaBp3irLRPHxY3XdSvV1+lhg3thHaLsL9fqK6MxHQvx9XHiM3GOd
X-Gm-Gg: AZFdTZeJn4u7Z1BON3iwv8kC0txh4Hh72+U7vYq3pyPgsF9KGAAWcGO8uDuYVA3pXfU
	LOn5ZDUjkMcnWkKXxP4sorbxlOBsh+VaQpRmB3HeI3v754C1ress5fUJxYADnX88XFfUdmNGDX4
	DOXA9BpmpyJjzS/8MmSjZkn5faDuKQA9FMAJrAtAheUpREilTG6bz5sYSF8Fh5YmMgxe/rQU4cF
	OOwWpGGuwgdIJz9b2S9Z7VPysV/8w8gtt/oY2iEJbCnLSplXUu1TqSSAMKuDAGNF5W4ziJxnWY1
	Do+IAmPZ1SbArc+chvWUQQ4Z32nzpmC5KanIpVoDOuKYWF0omkorWF34n8e6sS3t9zgKTER3V1S
	EYpqkfic7V4bpC6CyGLIiRuL+ws4ERb7BguFEhEfOLBdXbMeojU8/xbfzwi2bBXl6cLv49tCcuh
	xH8BQX8uLltGVaTmfQ+jU=
X-Received: by 2002:a05:693c:2d91:b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38b2795c505mr6271020eec.31.1798004625388;
        Tue, 22 Dec 2026 21:43:45 -0800 (PST)
X-Received: by 2002:a05:693c:2d91:b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38b2795c505mr6270970eec.31.1798004624721;
        Tue, 22 Dec 2026 21:43:44 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.43.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:44 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:12:58 +0530
Subject: [PATCH 13/22] arm64: dts: qcom: talos: Use per-data-rate PCIe OPP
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
Message-Id: <20261223-qcom_pcie_opp-v1-13-972210baf487@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=1286;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=iJ/X4ErSM/U1rdlQJHtzimAdpNbv/EQmKBUW3llk51M=;
 b=3Ns+1SNnxaRzYuSoWfd9PKc+4nTQuCCph3Tj7EWDPnHN2EOU9C8V2+ctw1wdZjDdPmqhggztP
 5TvTRtVJ6y0CO3jyXlb8EcGb6AfEV+AFj2HzR+5CuLpSKreweqqfGRJ
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX/Bnv56zAaQS0
 HNO6q0kOhJdInUjkzqneJ1XMyaz/H468gv9xo17k40JjdoX1iktUPakm1OaEoHkYyED6Ybf2fFx
 YN5dPNLuMJn7GFvGFdw0NfEiV6dxQguaNPhpKSoiPQ7tmjnwh+qNGiPZ+5ZzlNqQjQYRl/k2u8i
 HHtoNVXKtFmMnDV2CiV7GNC4myLLe56Gs5YbjbDbuLgxcmszVo54Lb10W1KCEbqhgLLJdZAEKHu
 TQbdXvljLJsz5vi/M5MCirvETNa67XSWx/vMgsZlUzMh9FIJYE0DI3gBya6cBI71Gh+apg6WU6J
 2Bsvxi9ZEQ7zjH0jaqUirB4ThssjOxMFny4dN6MBsN8o03Zfm5RrHfbMM+ulsjbfOXEnzOw2quK
 nXQiD3cPIrcqrLy7kG8bPzQuT+t3B+F/xOvkYQRm1vfosKA4TdESWfDzmPD+Qc2Ck7MpaIn5OJB
 ddtpXwFjj1c3iLVnpDw==
X-Proofpoint-GUID: KOOUBkmVW47kUCTZPVBlBc2snB-laJ6X
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX5UTEFTtNdzpg
 vpI6ohEgbXhyQEps2Gcvq8ojXzxJbxFHCFD8VKsPDxYmrKAq515zbCSBdgy2ZkhWJjpto0uQMr1
 1BHF34OZ0yKlSoXhkmZmjMjG0dKRhV0=
X-Proofpoint-ORIG-GUID: KOOUBkmVW47kUCTZPVBlBc2snB-laJ6X
X-Authority-Analysis: v=2.4 cv=Bt8IUoX5 c=1 sm=1 tr=0 ts=6b2b5f92 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=_k9ig2nQFDp-gxZIyLcA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

Add opp-level, set to the PCIe data rate, to the PCIe OPP entries on
Talos and suffix the node names with it.

This allows the driver to look up the entries by data rate. The voted
power domain performance state is unchanged.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index b14952b57d6a..b8313c84bf27 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -1377,18 +1377,20 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 			pcie_opp_table: opp-table {
 				compatible = "operating-points-v2";
 
-				/* GEN 1 x1 */
-				opp-2500000 {
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
 					opp-hz = /bits/ 64 <2500000>;
 					required-opps = <&rpmhpd_opp_low_svs>;
 					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
 				};
 
-				/* GEN 2 x1 */
-				opp-5000000 {
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
 					opp-hz = /bits/ 64 <5000000>;
 					required-opps = <&rpmhpd_opp_low_svs>;
 					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
 				};
 			};
 

-- 
2.34.1

