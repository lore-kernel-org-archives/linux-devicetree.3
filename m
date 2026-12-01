Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139261;
	b=QrrAXVORs1zTF6myDbeO1XZJ+C2cLDBeg0o0vTKCYWtS/T7mDXCPY/6DuN3sVq09EtsU
	 NOnxPbo5AukdGqREguhSvnJKVxC0aiopq3kdEpRNcxd7pZl7RkhSy/70ZjfHLxK3xc3ly
	 9Fj1S/eL28bRLynmZ6W8oUJj7ajAsqkryF6sGBpjyWZs8Q1lKYU9SY2rXooeCCVCyCPZi
	 KzpbV6ZSrQ0Ab5Jta6X9XUbVv8Hj8Ty66CT0IGtuHHm1pnPuOoEvcL4Jow6HtQ2liH9lP
	 wpTXDGr4ReYWyQWgqAQxo2Ajd3ln23Gp2ZjjAVVzV8vAvgGYlBv7/O8lX/KYXJoMOWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139261;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PrUWjWWqqo3ALznTwpERUoyYzJI8hQFmZ4NiP+o/xPY=;
	b=rYzEwJt/9a2QYc94Qkl2NtSlqErq1xuro0kIGpjNswzlwrqAL3mI3dkoAEjn8hUOxzOS
	 +vdChCRO9j2AjWZDv73vN2aHT5cYYEad1KWjbY36JC/MfcaLkpVfJ1iJwutzjVBaQLkdK
	 fAMtA3ak+R7GgGNjmF9UNd4FH9PjRdwERO9bem0uVwP1XDpXwq/6vyav0azprDk0w7VGL
	 cSSfuJbofcuJCkeVFTgXPok67VPLg5Nvxqq1LhyDxLmRxkpwhUVWorUsNo7lclgBgJOsk
	 7Km8jBlcFtLhVi8aQYduB46zAcR4ZfIVpElokh4bHoCI87qnXnA4pk5xC2+s9yl7zrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U1Jdcllf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DwIBEhTk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A9F606A32A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61A9F606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U1Jdcllf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DwIBEhTk
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6uQK2101053
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:34:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PrUWjWWqqo3ALznTwpERUoyYzJI8hQFmZ4NiP+o/xPY=; b=U1Jdcllfl9nLbESK
	wB9sZmo6NdzEyoDSeAWSLqHzqIaOe/ztjp3hIEXAQcBQJ7GHjT/YgDRTRnHFAk9s
	P2uR66gFjhCN/Bv56q9Kfw7ONGZ+mVvXlUBtuJ6zDQpxMPnzZF74l6u6nNYLd7Ee
	fP6yLb20j5UJqUb/t2ZkTRsr9ZrBQINKcncfrqF6lQ4Fo/p+6YqVbd0mJecfs141
	KqwSN8CWDGvXikJws1jqRtAy4KKBdq2LXrA3/adeU/ZpK6y4F+FqpSPdziSUBDTV
	fgd9fzqYvOHlCowpM4DQeo8UlgMxR/HGvapHHddY3KkURwDAXavh7sCiqXaL53Fi
	rPFx2Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4tj4q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:34:20 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso11733912eec.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139259; x=1796744059; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PrUWjWWqqo3ALznTwpERUoyYzJI8hQFmZ4NiP+o/xPY=;
        b=DwIBEhTkae0CX8LRScq+8GgoRfUaIo5shB5vm64HtO3y49bswKHGnuRdoU2mmTiozg
         7p7SkpmW+aKBszJEyH2fkxJYX2juzAtBiPNNS336hUJBdVQMAIHLM2i8qzjjgLv6Saiq
         fw69/nD4DxFuyabhLL27u18EXYMkApWZVVF6j+tAGwwsAqy9A23SmgWRdDnwstV6bQvn
         OPbiZx37iIR1DvpnzX3CjZj+Rrj5lPpcQeP0EQr4D6JgRyaHEl/QfAO9Oqi0Qc80jNqJ
         AX5ubIEYfVBYbmWRnqagJGFwv4gc330Mqq8OjZzjVHatdwT2g1eTrKLprrBVRnveedQz
         ZPsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139259; x=1796744059;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PrUWjWWqqo3ALznTwpERUoyYzJI8hQFmZ4NiP+o/xPY=;
        b=rs9NncmUnalsqB/OlWvoIg/fdkWDi+FXH7Ajuk/+V+CbF/6GZOT68ioyiLqUf7LQYe
         rO4mG0r8oYe5jJMbUxF22AU7vQHiu9KwvtXWWbVYe8K3XwNJtNsbemGgyjcrQIAO+E3h
         WiERcI/GvWv3SEfLD/p6J3ZopAxWt2DES5VYPUulvA42nWDYTvgZcR/1OpCRIa8GPfJ4
         TLKD6QyW1/SYWPPb4422Ay7UwFtjVwVRYM2sSQ9ZlFYljeVzwwGndhi2GCPUY45OqMNH
         pUI44bWmx9Q/QO9fQG/REleDRr9sbe7FCwIF3TQfbSdambZZKbr5xPZvk9BFuYF6x2o7
         zlHA==
X-Forwarded-Encrypted: i=1; AL+hErHP8q1EDwyDkqCBTuXKs7qQb2MiUzyW8k+QlX5iIqoJ3q8oBKGWOPkivWPlwrw2URGRsqzapbQu7qya@vger.kernel.org
X-Gm-Message-State: APuU4Z+b++OmJl8AEC9ng6e08Mwz9i8Ln9e/hetF7NCh8BFUuq1pxucf
	LC6nvCV2dwBIwQMcsGXVorUwNDv3E6Wol0Al9WF+Op55/tqpS8FiuNVWS+CfGACd3M2EvhqawIM
	Xz2L5xQU2+OkmzzTqUPzF8PXkDc0nFZAbla+53k5IhGQg/xq+eJNJeCVnnnod6rvE
X-Gm-Gg: AZFdTZd4zqYr9X09kthDOVEp7G/S8TFyAeBxNibMCcj4wkmMMWlgQhf1rYRrq7fXHjN
	cK6CXGDA840oJoSz8ZsoTkx2ljf6Mt3Pg4uWIn0dzae8NpUQ1+JJCV8cGYQBabuMDx7ot+R8yV6
	fgzyNHn2qHyICaHcKArA8/W/gts8gAjv3z4PK6TlVUwhwErwmSoxZb18u5FLbAQf78/lw11ElQi
	8vfK7mSwRHhDIqtSFmi91B+93s3EqlAwc3Gs06y7ZiwV9Km9ZMbZgkzuTM4Dq1G0ug6DVCBWln2
	FGY0/8+PdGdJG7mJLkkDS87rWfgtdnNMxwjlX9zwxXywxTkwcQFBlH6aBgjIM1Nvq3+EafvKoBi
	VW330mBXZfJ443RGl7dl985TNK/pH904KqVLFM2Wa2m9/rJa9kF5mFlD0gJQg52YOiw==
X-Received: by 2002:a05:693c:8642:20b0:386:9e22:ca4c with SMTP id 5a478bee46e88-3869e22cc7emr37740065eec.35.1796139258869;
        Tue, 01 Dec 2026 07:34:18 -0800 (PST)
X-Received: by 2002:a05:693c:8642:20b0:386:9e22:ca4c with SMTP id 5a478bee46e88-3869e22cc7emr37740003eec.35.1796139257989;
        Tue, 01 Dec 2026 07:34:17 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:34:17 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:51 +0530
Subject: [PATCH v5 21/21] arm64: dts: qcom: eliza: Add GEM_NOC interconnect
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
Message-Id: <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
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
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1058;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=916HZkghFAP93rS+Z12/kp/2/Tf4T1g4q6fUmpx0J94=;
 b=BvmPZfGMQLawjI3b8xfo4+qAdPz6MuFanP0GZbDc2prxtF/TP/4i4tt/Gf/oDePMpWGAB6Xia
 2+1qXlOK4d8DcT+Tf7xQLqJMasJBswCKMWpirbOAScspxoo0+45ifYF
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXxAB4S0kr6iJN
 JUEYZn6b84KV2x34AoYtxumGhriGWsbk9vQrW0AnT9pJEQTwvR62aaTdNXuXBz/LSRa0LCTHvkl
 RV3oBw0jDKQWx1UaJX3jdbSbpGa2T/kzuFIFveuctQjQ7z/klS0ldQj7DlLzb8bCy0myOKPS5X7
 SoFE7ArULvCpR6l4mcd07Rf+rnCTfD8yNRIMJ2fc0u+seLddR3Q5M2Uu/fa8nhrutyN4lSoSUlu
 B4D8u/dLWw387l7CS5fihwRyUeuiTQQOKVNg4kqj2ebwGANBcxcX6TVr0tQCJpSIzb4wovrEpoq
 X5I1Y8UA/PdmyOyXg6S4PS8PiMWmjVouhoPsW/tVHRIbISdyEKBFaG5lPXi7dNQ7dYEQe/lBKBe
 DoBgO0lgmtAqXVhIIjTZ9Wz0GlJF5xQNoe5D6LP3G58zhqMAADhCyuk8Ett1upRfuRMuGf0SwbC
 pJOCZ6G0e95oBJf/lxQ==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0ee8fc cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=kG0iW9uiJ9BVmnksB5QA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX3ou58qY1ocsQ
 2/xlWdK5DfHow+YonkOuIIPZ/3Sy3GiwRkM3CUdy1jwKNjjGsj2cgYxd+p/UnAU6ZxfCybE1/mC
 VkP/I9Hb3dojJ0GyGFlj0n2aIm91Jdo=
X-Proofpoint-GUID: PIAHz_x6kcK6arCe2UCbxHPMKTrmtS3V
X-Proofpoint-ORIG-GUID: PIAHz_x6kcK6arCe2UCbxHPMKTrmtS3V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061

On Eliza the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 4a125ef386c0..026de638ddcf 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -3410,6 +3410,8 @@ adreno_smmu: iommu@3da0000 {
 			clock-names = "hlos";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		gpucc: clock-controller@3d90000 {

-- 
2.34.1

