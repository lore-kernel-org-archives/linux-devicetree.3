Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797653813;
	b=NncjFzdBJjJYWNu44bYCpHsio02TDJh1I7hfeuu3p0oKoOZkIc12NhqawcUmFqr/LqK+
	 VTfa+A1ljEi6iKwaBJTDdiCKU6BZrNqE2Bup0COCI565TaO2HRJP0X3mjSweNNjLEJeWG
	 ZWF4DeNH3shSGjBMTP4cpVw9ezblnrLm7nqbw+YCuzhuEz51wG7pDTekD6/6Zkt9YJKeA
	 sAMEGuk8PvRic9h7irqqvhgkfj2N5IkXG1n6MCu8Y0XvDfpbMW3BUkX3y1OSykFQxf5+D
	 bAagUKPoebtYudE6XHV9zF5Wvl6eObYo2gFpx5XBhXzxn9SkToFZuDB1T9m7FZjgOYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797653813;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hpCBzhA4bjypk3uBTNu1orBoDXHZlbe+z68pk0oBp8M=;
	b=UzIRFKJWDgR4z5ApmzgqB2z6CtIty95btiDndZvfmsB4T1X+egh0hjg+C1ipGd0E56V+
	 zncG4gXet33c460jWVnbC75QETSMcmeFWwy7MjPtTwdZcx33xgkI+SN7Xf2kYJjvjljCI
	 LXvgsh9lkMU5g7B9rr2vv0xVArZym0RF5aUov30ZZes99li/pkxomTHTVp1fHlfoLmkCX
	 RIsXdRaC1wWTP6CQxY4IHd8uzKhuU3Pp3DVhwN6Zbwr/XDPSWFWcdYh4SR0TRIFaeaDwL
	 LhleO4EiNtSUEuBRO9xIjGcycYc/jLczqm9F4oASGEW2lJxf+osSAvmCgAU2/foij4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="epM/H/l9";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MehqipYR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E2AB606A337
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E2AB606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=epM/H/l9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MehqipYR
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2kn471621896
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:16:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hpCBzhA4bjypk3uBTNu1orBoDXHZlbe+z68pk0oBp8M=; b=epM/H/l9Q9hBbksb
	Z7ljspfq/AYrro1mAM1KB4UJdDed0/U0zmMyAbqmQEeajxq2aXddmjUURj+V6wGQ
	tsynW1ltDO7wq2HUitkQSp3KYvViC/Fs8DdYJdv/ZRnCkbES9e6kAcgB8xWRRLIQ
	Pp2Rjypl1p9JMtt1IflUwiHr53n5fjxIOSVUJG+8b4WGylkFRs2BwzrquM0ihDff
	TpoU8qWMA3VD+syYlnLytUSDY9VwTE37kRhjd5FzbI0A4DA74bThQDoA9atCs4Ar
	RTYFgED6b3GZoz0ltglT03n2NHAAr3BMJZZ3W3zhXTO8yqeBNlV1TeY5qGuGVnnJ
	oLyTfg==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nrg5b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:16:52 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-139b62317d0so479527c88.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797653811; x=1798258611; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hpCBzhA4bjypk3uBTNu1orBoDXHZlbe+z68pk0oBp8M=;
        b=MehqipYR7ZE2SHmV7mncoI/nLLHkbR74yKKK7nT7kz+/trTJSO4BYcVdvq0Ryd3xDF
         LKA4RB18/x0mkRoipvv5UvXj9k3m+6nW7abwAO+iJmORBSIY6cCOaImeCeyA8zFztmGY
         GObEXbbmO7en/MoQsKCktv5fTnlDq2nUfwXXbwwDWpfwAqd9ZGt/AY0oYpr6Z9jGT2rC
         XZ4fH/WsbIeHMryXARtZTa6g7/LfQcwtOFq9vRP3kR2WvMflkHg2Sddfo7m4+BnefqhY
         wTIxKDei2C5Sm0zu3z6u6HFZVbxKbJsiseNxXPB0LwzUYBuVfZABVQBJTYeTSyQ4M2+P
         P9Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797653811; x=1798258611;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hpCBzhA4bjypk3uBTNu1orBoDXHZlbe+z68pk0oBp8M=;
        b=qsYxr9nNMaFqPKuw+F9rUXCNR45KVSu56fWUuzZRK1MKp0+JavVYH7Tq/Qagab/CRt
         1JtxcXAj0vsZij/34nCUxoiCvyX2r80HS9NnTHioFWMl9lYME2qprCpM3Ot241Ic2G6t
         59g0aH7D1BuBUGiBNtdmDZwQRaPZoSZGpuCINkD0EPI5PJVYX3G/7NohYm0hTQX+pLn0
         z7ior7t1JN7Ofy7+WdOdJciB+LzheM5xYS1LKSu3t6zSpNwu2NlG7+VXBNppwZ4wlncn
         KDC5aPacPEK9eltDqjo4W3VGd9iR/hqm8quekPAxw0iin+Do96CZ4CSY7y1Iiei7tATs
         jjOA==
X-Forwarded-Encrypted: i=1; AL+hErFuMOW+s9D2jaVcre/nlay8afffKz8e9kDxv2bDCydMH4nWyebdQSZ7tKmWo2K8fK5FuDVTE/2uZ8g/@vger.kernel.org
X-Gm-Message-State: AB4q+uFHF7bP29fJWWy4GqlqPMmm0qaGiesyHj5IO0qxlYAHnIUZSjvM
	aYgAFFqUlapBhPXiYMJEd3NAHFZXtKsMSzojmXtF5MPoBmnuQrL7HF+PfJSRzx8gdBu7QQEFzFm
	TUOkG8GyU5wv+2TCucAa8wcbvnkpjLfNDlOyuIM0l0wXpHt0M3+x5kZwJqKPeyG01
X-Gm-Gg: AZFdTZenaFcnfRrz53Vl3hV5h5dPtYnEKJgTbH07tkIVugnRlQlBO9ovFMlYR4fuEX5
	LX9Jhm7YDqWaaEmT8EY+Qa8nmNQMkhZ5ZxMATa9U9XVb9RTo+0NxD9sAm1Cpsr+L6Jp3ZRoepYW
	+lYCMeld/m4fZsehlIC1zGu9Ey/ohknmQhd8E7pePttIywa5nEcYS4pOEn/KGWrykGXQXfGBQ9q
	Vc9U5epy7ZJN4CPLh1BFCRYEw2uJ6jntEmielj/5bXjMhW8jXfhkxCSnthwxWeYyw4eiDTfQIdI
	PWbKYx9lz7cBJf/hIl8JMIaElIZ3CypJ6jTwB9smUMfC8atIDGYq524ehS1sBy/OlSxz1THQFxt
	GAwsl4UYHicSndLXwcBF1y3i8MzXr/OZeA22xQmbG8hlBiiBBuj/wEn7C96pviiIXaSffpbs7+x
	V837VekF5cejv+mT0qP0BOGwuAFQjzN5HkIapA7+dZQxj3dMDldzFzvlvmn4lGkRYK3wJPXNToI
	oAoa7My8gTc5Hux1g==
X-Received: by 2002:a05:7022:b18a:20b0:1b3:b455:93db with SMTP id a92af1059eb24-1c1c2f55c3dmr320130c88.24.1797653811134;
        Fri, 18 Dec 2026 20:16:51 -0800 (PST)
X-Received: by 2002:a05:7022:b18a:20b0:1b3:b455:93db with SMTP id a92af1059eb24-1c1c2f55c3dmr320069c88.24.1797653810571;
        Fri, 18 Dec 2026 20:16:50 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm2061809c88.12.2026.12.18.20.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:16:50 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 09:46:33 +0530
Subject: [PATCH v3 1/3] dt-bindings: interconnect: Add Qualcomm ipq5210
 support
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
Message-Id: <20261219-icc-v3-1-4ec48fa6559b@oss.qualcomm.com>
References: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
In-Reply-To: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b260534 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=LXs94aH5GLyjx-_FEpEA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-GUID: vtRr-MoBWseevbcrFG_jlZI93aSvz_8E
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX1QEjJH+PUoIv
 +Sj64yBoh9UYBxz3Qqk/XC6WGbkkMgru9mk3s//kTk3SRJrrsrajNPMENpsmzqmDAFJtsczrziw
 DxmfYEvnOsqJQOMPq+zo/zd0eKqq9yRSerIJbhAIJv8YH22fSeGYjBKYGuPxbwm+uH0IIje7V7c
 xxiIwlnSgOfeA7qL8rCJpaTHTzT6gFZZJk6hzCHt01doVxR9Ffh57XI/xiBHffolnC1F7LBLX57
 Smx7YodB85Xp7EkgdS8WdyV6QZ7VupGdaqaK8mTFmUe1C9MLs7twAkdk9xyRUtUvdIdsDYbheI1
 It6LQ0KQMv3MXcGRrIg/DvuEXbzUBKLmPDI+qkf37mRJH6vWbnrGOi7XmKBB7F5zq98FayrCim9
 GXc8o1x1CUaRqE5ZKshAdyzaiRevbbvSrFEF/pqQWMokDZ722l3bTgKt0c2eqqm+nRUB93Q1anX
 1MUFGyzREfIXuAN0+XA==
X-Proofpoint-ORIG-GUID: vtRr-MoBWseevbcrFG_jlZI93aSvz_8E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX8tIWmvbQFH4V
 +kOjk2waDvaRjN9Ppn5SmtqaFfm17ORCne4cuBpJDkMCRMVllydDQQCctlAqLOi4QikrYUej5dG
 goZgoXPtCBG44BYai1BkMvlwIgV+PMg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190016

Add master/slave ids for Qualcomm ipq5210 Network-On-Chip
interfaces. This will be used by the gcc-ipq5210 driver
for providing interconnect services using the icc-clk framework.

Acked-by: Georgi Djakov <djakov@kernel.org>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 include/dt-bindings/interconnect/qcom,ipq5210.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/include/dt-bindings/interconnect/qcom,ipq5210.h b/include/dt-bindings/interconnect/qcom,ipq5210.h
index 44f8d35a372a..370d7dc7ceb3 100644
--- a/include/dt-bindings/interconnect/qcom,ipq5210.h
+++ b/include/dt-bindings/interconnect/qcom,ipq5210.h
@@ -15,4 +15,15 @@
 #define MASTER_NSSNOC_EIP		6
 #define SLAVE_NSSNOC_EIP		7
 
+#define MASTER_CNOC_PCIE0	0
+#define SLAVE_CNOC_PCIE0	1
+#define MASTER_CNOC_PCIE1	2
+#define SLAVE_CNOC_PCIE1	3
+#define MASTER_SNOC_PCIE0	4
+#define SLAVE_SNOC_PCIE0	5
+#define MASTER_SNOC_PCIE1	6
+#define SLAVE_SNOC_PCIE1	7
+#define MASTER_USB		8
+#define SLAVE_USB		9
+
 #endif /* INTERCONNECT_QCOM_IPQ5210_H */

-- 
2.34.1

