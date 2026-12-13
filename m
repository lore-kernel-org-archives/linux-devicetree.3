Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148515;
	b=joNMTH/ISyLtIhIps0wQlt51vN1yIVU0gmnJuSuYP4raWZBG6mbxu/W1v/22BR0Ay4UW
	 MYuBDDcnTDDFOYwKBeAW7LCca0uVUmUo61Gfm1nU0Sjkrw6BhCl2Pc2LkqT3xwTKvUqB8
	 NwNcYk0d/jax7JUfdUWmb/eMCpx5jXUVCnW8vABm3UOBhRRuRGSCFfBf5UPQ3LcXnSnbM
	 GJjlA/bGgj2JhTtVRt5wWVcePCSFJkIbgiU2fce8nd9YFhxoae/ezzW7IRKHD5ApmcUz6
	 vwumI2krvI/RhX85ssFY8GI05niIXXdK5y/spB67D0ZPgoO5WjUnFA0MWPGyvsLGR0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148515;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=N/Yclf98wz81d72aTVc9bLi7tZABV/qA5OAGmXMYLzs=;
	b=3FI2JDnUuebdQseDKDRM9qvvgLf4B8An8cEeZAzA4LqQ4LJ5VxFZjT1dnouu5yqmrSJ4
	 uNINr9vt10zzfkkvV7Ju5t78Zfx56QxgdH84SzMniGPg5fmpTZ5SH0I/SSzAUed1uI/63
	 wXJEXXJOuP+Z9Z/4pxH5J45fde4gYnIZPOx6ZcaXCsz+rEIC1Be1ewdV/QduPbihU/hyf
	 axj4t6UH1ypdz7W9j/4QoWk3ao1gJY46doYz9N2/I9uLnD/yr9ARRNzsYQY/qXdf1DVQd
	 OZZ06coK5lpWsv4RWxYLfEmOwZLXBn1a9fa9qg0xk8EsUq8Gye9j0tQbPj2ILE+a4Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XJL+Oomg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=czsHdgWs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD395606A334
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD395606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XJL+Oomg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=czsHdgWs
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbYR81651074
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=N/Yclf98wz8
	1d72aTVc9bLi7tZABV/qA5OAGmXMYLzs=; b=XJL+OomgEa5imPd994mF+h0qnhF
	uEXBPKhnRWemfHddMxFdksIoc9YvXu0wqbFNTVjFA8orAc6REkdde+NCTkHKzdQw
	erIQUfkDezXLD4AjxR3Jr2oWrBkpgn5WIwGkTDYg12pzoZXYViK64M/TdKjH8wJ5
	GGRAHTuI5Q4nOQrz8Fa/F5MVQygYcm8TiMyHE0719CMxzlnD1IL0XxrHiGB3Jjtv
	vVJa9KT4fVKQiVip8jhF4FUe9dZ79u44dkCxAnXXjnEz31UoXZyGud9KN7OtRWG7
	O3qSXCZJRwwe5aUZaXwMzaU5cUO44wNu9IORy+6B5P4nk93qz+HjSAtWMdA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk627na-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:13 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so5444232eec.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148513; x=1797753313; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N/Yclf98wz81d72aTVc9bLi7tZABV/qA5OAGmXMYLzs=;
        b=czsHdgWsLFe+tN2lSVf0Nn/m9KcThBmKOwh9eS/rEnpvakcU717tuTHMFQT1SrA15D
         rGYt/Jw+fV95RPAxunrEYUHnpIqZVHyD6uGv/MjFP90lmyNUwOxcgxuc884qMZ9Mgbo+
         gUPRHHsnADR96YfZwBtLcea3z7xw8vQguuHWh6x6q5HKFfgsmGa74XOuWplEMtF9X97C
         mu01vUnmMZ6RlyCGyt+lL3S3beMo/FrnBtlVO9cfSKbcaZj75Iz3DvaZy0tWrzgIC8YS
         jwSvsoM7J2YR4SQ57iv87ffp/AEMMFJ3zhAUD38KIR3pxT0iS33CQJS0WVfos87YvW2z
         fRcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148513; x=1797753313;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N/Yclf98wz81d72aTVc9bLi7tZABV/qA5OAGmXMYLzs=;
        b=AS+fqmu/Jwluf94LUALFoYWD3EGu0RXrDzGRpmdl24fgc7iPO8aC5WBpMH8nifJv3A
         j9/R43YTMDqprmsQiGbD755n5YNMUeeJUQEokhW2gAr99nVCF2s6gpUHDNgSOqo+o+2x
         jfw5ZPmt6WwTAzFNXKLJ2Q8w7pSICpz07xZNKudIIhfzP3g6bU+onZjRhdvMX4ZHeduX
         p2ytig3TKpo7oHNuz6V2QyAvLliPwaQg1D84EeATWKDm5yoeSXroB5j2TlcY8PT0Z1ae
         pkp1ZUzZSIIl9lpPshxJ9fPF/0uvtHa7hJEu/iNRahugyB5nzuiCf7dNL2PAXqqAPKI7
         upsg==
X-Forwarded-Encrypted: i=1; AL+hErHwUw6ETHxnFbWStArdqAZ+3DAJ+tten1TUYg6wNd9pPldDiDyfGcL4C0F46TFwpb8gi02KRnRdJLJx@vger.kernel.org
X-Gm-Message-State: AB4q+uERHf1DMe1oe0PZYXles0X/ba8vwoKXmreDfkO+ZMeeYfiBXkaP
	s90ct6f/ufJkYaLs2aZmO1eNfWOwZa8u+WNebILUzKCpM7L5dVYec6gkrPrlPkhnaao46GngXfo
	hhc8qIKKs94doay/BzBoX/h1dVfe/Tt63z5hG/VDCkqMwoQEDcRT3+Ybq4NH65cj9
X-Gm-Gg: AZFdTZc7/KAlq6ky9QTQ7u6RajD3f4h1Pt5hxShyaNGXWNtIYYRVZbvqUE2t8L0sALA
	jkJ98t7J6kKQ7+d7dXrKWW1Z9vSagibPKg/PrqYZlMFLcFkjOlAc7JQlwrGx1upSdzUKHWMVLpB
	tUOFe/JGK61Kvs2p40vzRH7zQX4ova9J+JcSuJD44wvHfB15qR86rgchXqbbzOqUZTOi93Qnx1P
	z5cDxUVnKnXYX80GLtIIfYadp9MgF9NQJ7GyxrA547oPgMPzSvxKHi2poRJHB12OSp9ZnUSfBXG
	wf6/damCI6LGuZPXhFgnoqN63h+xrS0FHqmQY9TwGHIzwHFjalUBIGfqcIeIN7NboBrVeWuRQhl
	0u6j6w7EeTx30ViU9lvlBabWpzijUtv5/JdVtztXQKiuylprz1gyoOlBL/If3aZ+WHO5YBaDPjV
	QzCJdK079poKQXEQGBpmvtpVg0S6X5o1AgWuohVFqD+tM=
X-Received: by 2002:a05:7300:2d07:b0:387:db0:ed7d with SMTP id 5a478bee46e88-389fc9487bbmr3545981eec.15.1797148512696;
        Sat, 12 Dec 2026 23:55:12 -0800 (PST)
X-Received: by 2002:a05:7300:2d07:b0:387:db0:ed7d with SMTP id 5a478bee46e88-389fc9487bbmr3545952eec.15.1797148512224;
        Sat, 12 Dec 2026 23:55:12 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:12 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH 02/14] arm64: dts: qcom: hamoa: Fix fastrpc compute-cb reg values for cdsp
Date: Sun, 13 Dec 2026 15:54:29 +0800
Message-ID: <20261213075441.37369-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX5Z8PDgU4AbY/
 e+v0Etpv9UTyGriKfPDlWkiJKk62WqhtaKXxnCriSZjNalcwaaXrFHx2R3WYbgjVIeb5WMA8AD4
 QtnzVscvJlb5+z+TOV/+S6w9U3Sc2RludX4Ztu6kOHO92Bmc0FXbnLp6M/TQsznduYte5Ybj7r1
 lay9yU75wDl/TfHBXDfTJjHNawOA8wQ4uWd+6w08PJJhpCR86sl0KSalnkIXtAMuEaUY3L3Ba3U
 G5PjAYA9Vyh0Rl9fmICOlqnxlVCxHPHnY7FL4xpgL46Yzt3PLPufijT9YhIUr/JytoK6f9r+Kup
 c6dqkfZXtiBAG7AH3AHpTpGhecb5dx4eNnqCB6KMVMlqZMibEH5IFZ79q+5tPh3VLRov6wzqilZ
 tR3bzK7jkebbjOXFofl/0RaMISw97FkkfKPku+AQeK/+G2FMzQKS4DPnJTbrNwqHzDtXrYGU+U+
 TTEQ3vNqCpBukgl1/1w==
X-Proofpoint-GUID: wHP-TdfSXgf6G0sJeFVmY-6MrQPMzMlg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX8zuCkpkmQfMt
 +eucBD2R2nr8mGvq/ow1lzamfSdYIol4Q02J4w2ImwRgi6Ci50pGxYLzMpOXeTykG0gV1EjV1CK
 tFLNyToZv6Ag0KMcQKkS5lReMIMFmNk=
X-Proofpoint-ORIG-GUID: wHP-TdfSXgf6G0sJeFVmY-6MrQPMzMlg
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1e4f61 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=y7_o24euCNJqdBkyqwIA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130031

The reg value of a compute-cb node is used by the fastrpc driver as the
session SID and must match the context bank (the lower nibble of the
IOMMU stream ID) it is associated with. In the cdsp fastrpc node,
compute-cb@10 to compute-cb@13 were given reg values of 10 to 13, while
their stream IDs 0x0c0c to 0x0c0f belong to context banks 0xc to 0xf.

Fix the reg values to match the context banks and rename the nodes
accordingly.

Fixes: 653f0a1e7d61 ("arm64: dts: qcom: x1e80100: Add fastrpc nodes")
Cc: stable@vger.kernel.org
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 7d540e839452..c8b754831f56 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -9292,30 +9292,30 @@ compute-cb@8 {
 
 					/* note: compute-cb@9 is secure */
 
-					compute-cb@10 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
+						reg = <0xc>;
 						iommus = <&apps_smmu 0x0c0c 0x20>;
 						dma-coherent;
 					};
 
-					compute-cb@11 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xd>;
 						iommus = <&apps_smmu 0x0c0d 0x20>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@e {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xe>;
 						iommus = <&apps_smmu 0x0c0e 0x20>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@f {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xf>;
 						iommus = <&apps_smmu 0x0c0f 0x20>;
 						dma-coherent;
 					};
-- 
2.43.0

