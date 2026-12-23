Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004623;
	b=JW9ibw0Xbe1P5+ebBZ96KXawGUh8cgcDbi+2RW0MFh7UdfU1sybveraoOCmu/Y9XQl3m
	 +NBp61G+03ruwZxdYnhcZ8YpUoNRSWKEhrbTHJ6dSk1gU5qq0a8hDXyDzvCTnilI/rkO+
	 t5t4lPWpHBz+w6oDwcNQsyfY0E9rRPY6zM3f/f+1CNN0VbhjiY3JRCHK4YnmYqHuPTJk0
	 cy61x5WOABzJrVO54x9wrpZNkvKW3dC0yGQtwjMOG8t54qeq+7pDw6stXRd/da9tO3M+s
	 6KE0KroA2b/zoD9v1FN43NsEObA9dFXnNJoArIlfJe5eZ953fW9SVVTzw8zXflfOSeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004623;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hdXtiY9Tn0h0a4w44TfAo9KiQuxtUOdi4b0g8EajB6Y=;
	b=ergBq2S/H+J5GMll3cns3JNEBo4yz62Jkqle8wJsBWfETV06WierdL3QDiyKuVCfB5yr
	 /qhntSesr674t9+takNyU5mZatMfelJGz8FECP6N5s99EW1iHytiqe4sevs/gTDQ4bHH6
	 z/6KGG6pf4y0dGMpxOZt6Wr0HoWlHErFNx2FkASR0jNg7uhsGC8aZ1EmhT7D4YPxjfs3g
	 oDeshoH7BvmNerwtVSWWfFRn2LweM+ypinssNHvE9UISEkgX4PnVXgeX+Mqcn1hTzD+GF
	 CF4xmPJ5lWwIuKggZrQmpZpv3eyxyQZjcHK0q0Si1kC55lDln+XaguymM35JNHJSqsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="j0/5xmCA";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HxYlBCLA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BCBE606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BCBE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j0/5xmCA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HxYlBCLA
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41LBW2288814
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hdXtiY9Tn0h0a4w44TfAo9KiQuxtUOdi4b0g8EajB6Y=; b=j0/5xmCARMJnSGKL
	+6egYxq44aWi7ehBD5SJ1oQoKMJ0U/2+p9vNDDRBwqV/+EtlA9I0RKmT/EVBs77w
	LKFg25ckjJr+3Ku7ZdDBklsGzEv2Z9bx+en7HT86DDYRHQ+uaJNS9a7ARbOaWwEO
	Y4wpD9lPaxFOl+Y8+m7afYbk/cct1mCYlnNoRr7S154sZO/P0ey0/vUbxyZnlgoh
	bBNBM+qYGxETBsMUqu3Zb90D420rqtMis5CSgWbBAR6DueOeWOXCDoDWfElgA3Ff
	7SbhCCMOZIhpV9zA4CaZHlBrDAM/HAnAj9b7on1+PvGj24Geiytyc0H0gCEET4z8
	TH2H6g==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr6c5rd2f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:42 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aa7b42477so2426550eec.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004621; x=1798609421; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hdXtiY9Tn0h0a4w44TfAo9KiQuxtUOdi4b0g8EajB6Y=;
        b=HxYlBCLAex+wlCCU8CGNdNA0IkPAlbCetwQWrKrnXIwqa2F8lNAOEz8NEqfnLyWnet
         qWxLCAc6LnUlKxw4WvXNpiQf5Bw8FIXzYXWGoKxZtg8xfocGftNoMJEfBhMtE8kcKZC/
         ZM4lut1LBlXmhhOAxqW0EN50uPNevEJ/T9iwIh0qU1TnlCAg7+hWR6mAlXlmsnX1qA6O
         xB8XFn5uboeVUUJspB8gD2vCFc19H6nzn4eHopR2WW+jPfSTaL1xiUXtjh+C9U0DQltT
         IdCYX6m8W8Lv87OrXSW1SoCS8zyWLMZjfd9JRUL5xDIdFRJEqJ4A05EiN4yxUwBvtJCy
         HILQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004621; x=1798609421;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hdXtiY9Tn0h0a4w44TfAo9KiQuxtUOdi4b0g8EajB6Y=;
        b=2fVPdRMcyqKE0cRsZPdUWLnaE6tkDN7s60/6lEp+xhCnKxLWb2v06HVczrVV7wEUax
         N5GyuYnUesAu/i6CtYY0JKgwvpZWpfkwKMCnS+sP6ePFQZiR+s/KYMaqcZboFUQodEMf
         7vWcOehRyoo/0qaK8A1vILq0X43j2RiH5iMr1BnC+4HIxMbaZxAYCTZRAPZdeGFbO/pP
         OwX097rLli8lTzKUdysO8hw7V4dF+lbTtTh0NRK/21WCW3P1dEST+AGW5br4olZ11NOQ
         8qYkE4g+IPtxNxKEw5RZwa6d+ZUc08ybLgXSBVxxt7CeWFsbwfXWdvBSb+7g4gVEq7sm
         m3zQ==
X-Forwarded-Encrypted: i=1; AL+hErG+z1T1Yd8+xBy2jx2nhurFMC5crwkLBLyPtfAOHcv68Zjcm8NKCTM65gZ4wuWmt/YxHruyx0NPJToS@vger.kernel.org
X-Gm-Message-State: AB4q+uGzFSkUgkaQalegAWnMrr5m7ozA/t4xiTTimwWTPWodhOSVm+FY
	0FREygotqh5lCgDOgPzUsOYg5J7RphMGV3RIe2Ag77TZcVT9ZeZgYIBcb7GhwbSO7bS4FT/SmNC
	b3nbDtjtnHfKHJ0/+C6FxjIgJ9RUHZSEzBKRvo5UgDrXiyQ5s+xzymOdzowxI8OqP
X-Gm-Gg: AZFdTZfi9QdXsr/MJK4nS4/ArNSi7R3CmzY+OgvcpMM+etf7ZZFJqtwJW6ZL4YGEOjT
	jBORci8yUCA5QAGXjzUkYkvedFtv90aQO00GubYUbCxZcRbSsr7grbO3seKMBeZ9xbPwzb4pUwo
	hgrgbfozMmE8nVRNFEJP/ADc2NDWST8HnczsCMpVHVbtLOEUVEzr7v9JwQHm1o6+ZURa+VdoJBE
	2TKD73/yJ1XeUfAU/bwjfByOcWi8YQxyhLvMv8Rnj2Ryi0Vews1PLjHIoKPB4M+VSgVhT8enk+I
	r1bB6vT12qgjp0/LqtMLje2W51S4ICNpcn177k86f+sSTCyD/7qOtz2GGQUP9IektDDmAhpQxfq
	SleN62vrQeEDEwezFVxPPwZ/YkNNgFd/4Z+N7BfChSxLniFbhPE7ATMACfCCPUsyw10XotNYDv8
	cwJ8gDIRx1HRDPNacaAzs=
X-Received: by 2002:a05:7300:6da2:b0:38d:d54:5ce2 with SMTP id 5a478bee46e88-38d0d545f4bmr1351380eec.21.1798004621456;
        Tue, 22 Dec 2026 21:43:41 -0800 (PST)
X-Received: by 2002:a05:7300:6da2:b0:38d:d54:5ce2 with SMTP id 5a478bee46e88-38d0d545f4bmr1351356eec.21.1798004620923;
        Tue, 22 Dec 2026 21:43:40 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.43.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:40 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:12:57 +0530
Subject: [PATCH 12/22] arm64: dts: qcom: monaco: Use the lowest valid RPMh
 votes for PCIe speeds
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
Message-Id: <20261223-qcom_pcie_opp-v1-12-972210baf487@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=1833;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=s30IEOqckaE5UjozXF4URA7fSPFNWa8u7WNxZkiRnIY=;
 b=zxXJ5r/6Yy7u8UCiMMQVnBzR6on+HkbjaabKE+r+zaJcogX7taMvR3G+h3NLltLsSRduP4ChI
 z0w7mw8YavOB618ntzNCRckHJtKnhfPJPbu0dFzFLL1501fFez7OdJU
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX7wqpQgxmE6Bn
 Fct2o8SiciInFp+5UjQyk/bkJs04etpxqNtMPR/E5cJaGembCG5Cuy6dkIFMNFW9FvpFSvXoQMI
 yx5bztbFjWcAi8GGFAb2IS3RFUdEC+OTOoShiQwtTx/Kcj95o+BQ3Bc9/V/YPiBqIB9+xpsL77r
 raA+6KB2BTZSLxYmUhj4d9eAugDyZ7F4/U53G9kn2TD4PvpuJUajgw3sktX8q0oHCIlXupOaQ0q
 uLPdEVLUPIO5drkkUOxO4GIOCERm1/XC9WS+PPdX5syjlh/iTE6JewS/fW2xs0xKzbxlQFViLFo
 /IR2aCksi4GMwqgsHn/6EoYMwXWS3UY9b+D/Rw15B34YVZg2D/UZ4IWto/K68lKpbeJRBoK/MDV
 TsP24qKbxgTlN5wF3tEQikmhJY5LRZhA6hwElISykKLkYZSEknYfAX9o8uWlhjnJruI+hllLs4C
 +7ugUSfnAvOeVgn+8eA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX1tzY2coFrUl+
 kfl70eyN7s59woyYlVXQbMyvjmZto7Gm/0il2ck5640DIj+pM0mmN1KQvh51aTVQESeBXca/nfz
 7WqW70rBnFFSFzTRdX3dkuaqwbwaLpw=
X-Proofpoint-GUID: wb4kadaN04TZdMJngQEa41xU-3z90F56
X-Authority-Analysis: v=2.4 cv=RbYFmFtv c=1 sm=1 tr=0 ts=6b2b5f8e cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=_k9ig2nQFDp-gxZIyLcA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: wb4kadaN04TZdMJngQEa41xU-3z90F56
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

The 8.0 GT/s x2 and x4 entries voted NOM, and the 5.0 GT/s x4 entry of
PCIe1 voted LOW_SVS, which is below the lowest state defined for PCIe on
Monaco.

Speeds up to 8.0 GT/s are supported from SVS_L1 and only 16.0 GT/s needs
NOM, so vote SVS_L1 for those and NOM for 16.0 GT/s.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index 917de20a5793..f098c41d12dd 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -2393,7 +2393,7 @@ opp-8000000-3 {
 				/* 8.0 GT/s x2 */
 				opp-16000000-3 {
 					opp-hz = /bits/ 64 <16000000>;
-					required-opps = <&rpmhpd_opp_nom>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
 					opp-peak-kBps = <1969000 1>;
 					opp-level = <3>;
 				};
@@ -2593,7 +2593,7 @@ opp-10000000-2 {
 				/* 5.0 GT/s x4 */
 				opp-20000000-2 {
 					opp-hz = /bits/ 64 <20000000>;
-					required-opps = <&rpmhpd_opp_low_svs>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
 					opp-peak-kBps = <2000000 1>;
 					opp-level = <2>;
 				};
@@ -2609,7 +2609,7 @@ opp-8000000-3 {
 				/* 8.0 GT/s x2 */
 				opp-16000000-3 {
 					opp-hz = /bits/ 64 <16000000>;
-					required-opps = <&rpmhpd_opp_nom>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
 					opp-peak-kBps = <1969000 1>;
 					opp-level = <3>;
 				};
@@ -2617,7 +2617,7 @@ opp-16000000-3 {
 				/* 8.0 GT/s x4 */
 				opp-32000000-3 {
 					opp-hz = /bits/ 64 <32000000>;
-					required-opps = <&rpmhpd_opp_nom>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
 					opp-peak-kBps = <3938000 1>;
 					opp-level = <3>;
 				};

-- 
2.34.1

