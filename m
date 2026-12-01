Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139228;
	b=DPMqIf1YCy4x1GTrhQX4x5Qev++BfSzcvgn1xSOgtqBNCzZLs7TZPxGonAlOeW7olLa1
	 TJzlEXpHlvTV1N9nTT24G+G8cPJh9r7LauQtJNtbSA/wODNRYQKRM00N8sbFAbWh/4t/p
	 R+pVOwiWzgvZEtJlildw0EQkFm/mT032UyBBFboPPO4/3/aWXmT/iRPnscVEvpNOHVio2
	 LhpSdRvpQA0cdil4mXarBSdjnTIc/L2HOrd/GKKim4W1i7xeIbiPiYqV+T28yLn4AdF14
	 Ec/stdHcn2eclExf5QGBokNlA9dNXafMhNJD31vOR9ZrNfb7Q6XomtFbUXBQJVBQUNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139228;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=S8zPOKW6X5fGUe/pgh/KUzBo9h1BDtUoe/SgZ5e7pxA=;
	b=H69LvrkH5ZBUL8S0wc7CLIQeNAE3lFI9AWz0y7C/xYi1EoGq7G+E+y7i/mfiS29zPkOj
	 1ZLE6L24qJXFkcZdvXaZyW5/NFmDCJU7/r+psyQvOD7JaRilreQTgYZBLK249QfIQXAJG
	 eAxR5/W/pjwSyGHHhhTlZvO8rLTl5keape9RnFKeFaS/xJ/SkEisQDnWlgiOWApYgAl4j
	 fAoD+UU3ZFz3hQbHYmFXWIPaoPPEFi7TLn7fDKfq5AnMF1Z3Vro0VnEaEsYgwVvYHjqlf
	 FKbc3zYvh1KhvQJEyYIeHD8QHZ4nNuUf+r2T4bUkzZdPULDC53qpoALIUTgimjUCUAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Me9wcm7z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LHkrm0wv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DB1606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77DB1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Me9wcm7z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LHkrm0wv
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F74tQ1719323
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:33:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S8zPOKW6X5fGUe/pgh/KUzBo9h1BDtUoe/SgZ5e7pxA=; b=Me9wcm7zzAFMbV+D
	NRIVpfVx24FEzn9X9Z9VTGXnGG1hZwWm747fqhYwsf6yIiyFmc9z9JDujwSx7fcb
	KwraPvMyZSseNLOX0Qd+Pd69pX9xLncIBr+ZsY/bbrmCg+TbBM0Ocv9SZIeEbRxC
	j+323Zk0tvB5cRd8N/m4sghwD306ylDT0JCJjZ7O+NeYYT7sKqJPBUPkg1+nrFlh
	xpo4WXvv+B3MfmnZiquROvTepcfUj96KjBhsa/tKFy2u51cZBGh0bOlJ1cqAg9jA
	J0pSn92qZ4YmVEY9+wOoMpUcynMdTWKpzBUvyz2ZjCDQeyC2ziyK5SZVC1Lqz8ad
	zpo6sw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg9nqk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:33:43 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3854627c1c8so15215010eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139221; x=1796744021; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S8zPOKW6X5fGUe/pgh/KUzBo9h1BDtUoe/SgZ5e7pxA=;
        b=LHkrm0wvf1dV4+ZBblHsYq3s8foJ+WKujHtwrb/0MFfEth2ydIjSkZZ2VHt2LUkFtY
         syCyeqLJJE+icqRjGqpnNkQUMOhuOsWgz//a1llX3GdjpMZmlyzip9hbDWMqFjQIJMvJ
         R+FSFNcT+tpwB2e7GZbyaquHysl4HnOcuy/KUx0D6xcRwYZUskST7G69kpJJnv8hZDb/
         8DcvGprPC+55j9oryPCiBeR4O5sTRW/zCBKKNQLYQXr3VqauZlBFOV5dpFkLxLJe2CUM
         o+mAALz+dKV6pE4FoshfVw0fHrU+ptTwrPt7eRgZJYHsVDZQa2rkaBBFu280tnaC1LMh
         rRPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139221; x=1796744021;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S8zPOKW6X5fGUe/pgh/KUzBo9h1BDtUoe/SgZ5e7pxA=;
        b=vTbiUgPdkKFonOmEP4Wo33sBbGI7HHGjNyeixTNziMVo+gaySUba7NHEZhtPDY7BQL
         nz59pshgKqE2gG7YsXYzPjNbkqYc3MPi3PRW5b5a1ljd7HWL1EODZlcqSfdqGTKnoRSk
         VcTwdomfOVnhZRFYXeTvSHsgEsUsOBB91XCh3XBYVfF6Ts38u+yhsPRJHx2rfXBWAsdW
         yrzpF7eWs5MRdajwphfYdHXLyHsxNJVnzWJgTT1He/OMbulw0aQe1uHZGFSDG86YYmf1
         EUKqZ5gtglJvi4KyflunXsOObMeqVKE7s17Uivnex/Eiaex1lPzTpFKN9xiuUP3v8VKf
         dqag==
X-Forwarded-Encrypted: i=1; AL+hErHt7WC/lwHWolcm3lfXOms7BMSOEFBjdPfGi+/nX9zcrBVGh0PcrECpS0KX92YuURokSwrMAg8NsXjN@vger.kernel.org
X-Gm-Message-State: APuU4Z+Wn0CIMt9EuCfJo1gQM9G0WOG4LGuiIMvPcM8gYeQ4ru0x5R14
	VtOsaESncgvV/rt8cPBmpFv5PNJV45ODAUeTqBa6uH1Y3bfYHHg9u8hVrw1rrXJobyFTlcWYbMl
	m4S0bfUVLqUIcMH+8KRFf7VL1aEQ3m0XTPUvJ7frZiNcq/9q6zRT+3k27zBTlapxv
X-Gm-Gg: AZFdTZegoI72yvZJli4bPXRA+4N6/ZtVSxkhMln6RTYv5kLJ3RTeMw7mfwhVTfDvV0l
	qDshJQYpQIJ8HlOrcalDlUJ4t4fCQdLXPSD55c9apYKT/DtGev0t+Cm8JsE+uPZD94rCkPu40b4
	XTYIaC55rf276HtJkMk0QRq989hqxcG6IsAfqsdqEqlZzBpYj/jHmqvKM3ntqBQbKtAVSprh2Tx
	o14sH011TQ9iwUVqCc+Ir2s55tVS5IUwXD24kc9Fvp3XXnwa6dxFfyUAnCzS1ne5UJ49qOjlcTL
	oq4WHukJIAgIqoy9XXCqq6DKAvDih5Tl7cr/QEO1wgsFzxaffYWFV+Lf5+++FQgSuRpOTdm83V9
	rC1p+sCL2Fx6U+6o7Np8S1HHdT+doW6bJB9E+I6IxCDaF/pKKOlio3j+Mer4syVqvElPA1SnoH6
	glGc8q
X-Received: by 2002:a05:7301:6083:b0:386:a01f:a36b with SMTP id 5a478bee46e88-386a01fa8d8mr46616285eec.35.1796139221098;
        Tue, 01 Dec 2026 07:33:41 -0800 (PST)
X-Received: by 2002:a05:7301:6083:b0:386:a01f:a36b with SMTP id 5a478bee46e88-386a01fa8d8mr46616174eec.35.1796139219531;
        Tue, 01 Dec 2026 07:33:39 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:39 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:45 +0530
Subject: [PATCH v5 15/21] arm64: dts: qcom: hamoa: Add GEM_NOC interconnect
 for adreno SMMU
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
Message-Id: <20261201-smmu_interconnect_addition-v5-15-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1163;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=VIQW3PJe2+yQkwjAtWtzgm0NEMFUtYJKB2rrTARAoPs=;
 b=8V7hK21Hlp3R6cC4eM/AD8Z5r143tPJSPoht0U5BzCnAUAsYxqL+296H7JvjK1BzKByzS1nKu
 toeGIyr23HUBEhJv/D4XxxmbIG4kJj1ypJQI1P6Z7NGjEwMsewz0PXd
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: 5I8RuEabygDJldTxShw18zmk6p-AqGRZ
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0ee8d8 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=WAcSZy-hVgrt5OVmuNwA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX90X27wawvuTv
 3dZjKxDjeHmeHJna9RNFyxSqmqLIsjoJK2uIwoWV2o3IcI1mqIE8Mh0ybT78mF2LzkZPDWQ4l1k
 l+8oPUmdjN9lJnQG6jC8ZY+I47m7Tr/DgRT2M5D4zK1RE0ueYEzAKu1U7XPCpKPkG2dcJ5QAJs0
 zE7OgsyaOh4jAR9ocE1XQ19NmtlSiY5J1KMG6A3adWJ08H/2WK0KzxGtBbLjDDQydehDpzJM8aY
 WxmW1sBVlqLMaorEwUbsq+5qbIGozQiWPTOti8SM++UPBV4VXmRZSngIeH56isG3R6TJjkYfLe3
 rjksbSbGTQg2+L+xUfbzRTB9UyI0+IKL+9MDY0Il+Nz36K/IU7/M/7RJAaqkL3DpHJz+qFPBOOj
 Cgh2SL6/hpGc2V8Tscw60j5OtadMvrW/Qh+7+Peh0ffNG4YVT/LmUfiaw0Uo4xHarh5lt7g6btr
 uGve9ZbjAAx9ZvYX+NA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX4tIUK7eNKc0D
 Cmwd98qJdlkFDLWtHUk/lgIPHN2kXBI6DO9HRW46ogB4pSEmyhBd7GBVZea2HQWVPzPo7O2uBso
 YYHxnFo+tDpR6XD9y7MPvVuMi5Vbk6E=
X-Proofpoint-GUID: 5I8RuEabygDJldTxShw18zmk6p-AqGRZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On X1E80100 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 443c1a5c212d..f5b720d73a4e 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -4289,6 +4289,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		gem_noc: interconnect@26400000 {

-- 
2.34.1

