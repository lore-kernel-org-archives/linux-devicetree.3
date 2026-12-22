Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962558;
	b=sHRZDxkB8JJhqHYgzoeqee6+ZJinILFuSsfpHXl8f402ivLTYo6qqrVp6n+ZxUkNiTza
	 mIo1whYIgsGsHeshAS6bFed+e7giYz2ajOa77q7JrG8NvbU572ryenvNlTrrTE1qbann2
	 tigdfdnVDr3iwgfil6GYQXyH9zTIiAG21LVgMNJYGpvLFYZID7cp/QUNdcZPT7/Hgwy11
	 UFqmin0rDJPCFt1is+TOWY2WWFSeTtLwRimwfAZrXsDjRzhFCKB0UVQLBUZ3dCAdUsynN
	 NtV1u7QOfT4q5urSJVumotFymB59VpCbPdZ62L5nGvs5WeAl7WzLSwk1i9aP/0qxBxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962558;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NbtVPWxgnTrPHLUT7t8t+EfSKTw50N96CZk1oBAN+ug=;
	b=ngynzpwBVUz9QIk4QABNYr2fRjb+ZgUcZ8HwRqV1eWJyqX8AhVBloTdgcSID3IMexjcU
	 j02t5ODAZtw4EAKAWPhXcnhTJaeakuoRf64UerTwCoILkoVDT4ti7Pe+nHYeJcIA/zm11
	 iDcsPI/MWnGPhESz3FP3VjNar+TPY0U/tpui2ybVJcC4gz74iDnBEFgHs9iB7sXwLLi+X
	 e1wxjSBwtXXAaHViq1w6dBMeMO797/jzqMTYKLmhu+4MU4cN5OKg//iBqbSpGAw7qwlGi
	 RgSas3v02hVMO/NtQQkZPlS8d0JceFG18pPJDQKPLjwFdQ4e0NMZUv8PJ0zOxNdKOYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UiPLYmQO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BEeFwugT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C62E1606A334
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 18:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C62E1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UiPLYmQO;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BEeFwugT
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH4vLa2144286
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 18:02:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=NbtVPWxgnTrPHLUT7t8t+E
	fSKTw50N96CZk1oBAN+ug=; b=UiPLYmQOfG276drpGBoDzPCCq39CHBPvFvJL/y
	QYR5yrEzB/VUfd1IZp9f8VF6S8YLamVkeG+G26G6456gfCL73M6WY7uf3miIysG9
	IzdvYujlmBZu0KZErbMAz0htnSbelNO30XdTk0bSD2EaZT2UtKI8i/83sMe/1/22
	kCFXPgIX1VwOKoNISJ3aZbBkqsEFOjW4QVB/dvYdbuA+Bln0WXe5C8qazCzQFCQu
	dte89VMG8Xdo9jAzhuDHtGffCtW3pVXO/B+JwvswsX8KuUDWGzMhcETvtfbi++cf
	HrbTpDbqpo4kMUYBxurzZvIAt+d3rHrNhMQFRn2vZqFajItw==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmqrw8b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 18:02:36 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b8f15a023fso12619647b3.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 10:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797962556; x=1798567356; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NbtVPWxgnTrPHLUT7t8t+EfSKTw50N96CZk1oBAN+ug=;
        b=BEeFwugTIIrD+6FhGzJ0XFLWPtmgv/4Lt+eLISoFuPbOKcv4fUilJWHq577a94gyze
         DQ7i+ZclGRDKhM4+G4mNuqCyXo6YWa2o3YKOtf8uO5+so9ytCZJaeegUbVsh6+5N9Vxc
         x5mQVAjQYN5S62mSdYHpAI/ULaMFiVZtEGBmfMZ2oXZTIQTJQOpid1sXKWvsfmlRYd9W
         P+dP4jU301pSLqb2LyP8StaEAcnhf89zmKJUJtLmGjbHWrgI60TZDzc/svV/wHoUt1ND
         F8TSknDaWCMw7CjPdH2KDXkKB3HoA93XpBneUN2wOJa/3Itg9YP3TWYssvB44m1seV8w
         TrPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962556; x=1798567356;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NbtVPWxgnTrPHLUT7t8t+EfSKTw50N96CZk1oBAN+ug=;
        b=Y5x6eg46J6E/uHCz0vWS2gRU5GmadV0eE6Cu/XZuxej+zsttTsZ/YF0uk17poG0su1
         8Pg5aTeC24eQMl22djdQpgvZRb0/H+8yqroEE9HBxeIryyid+h38wVqKHiUGxnstE4xx
         kJHDFC0VvspGr4a8HA1TQxhfpsZ/MafAbIK3HUcx9NEI1RnZkA+0dpHBql6G0P3xOZ78
         gzSLDHxtdYD7vNK3ru/u1cF2URdiqjOLEf6JVpl03yFWw9xWmsx6tgpTm6iQ8rFm6bqe
         LHFnzI9dEfwNlE1O8+0nQMGe56Yj0bctVUASb9pYYK9HWudMy8MJbErcY6nQPfFIccfb
         geRQ==
X-Forwarded-Encrypted: i=1; AL+hErG5IpMWJO7Lh1y2twxgzxhrtwmmwBSH3eyb9G295mVh6aUfzPdEIhSH9ZJrIKeGc3uiALqrqDVWWPab@vger.kernel.org
X-Gm-Message-State: AB4q+uFqCdtZjxm4EaNVoDn3EkRXjhnLnWi0/9HpoJuAYh93I32ucGUL
	kNbDsTTkmsT7if8HqTfSCTd8HTyDOQlv9t4ixv90wFpu6ZoGT+jyix0vA7fd59OODv9NxeYTLiT
	3LlMDhNJNA2byQ5nJct0Ek2CyXmQSQc/0xsv0DtgcDbi24nbMKTFuDm4MO2TS7N6S
X-Gm-Gg: AZFdTZc2y80JG61HZYpn8YzFdUFdB4aVaUwLXGBQ6kC5gSzBwAlxxCKbj4YSGp6DOnI
	A7RcLlT8kIsU2AwzrHzI2ph7mE8Tn54oQurCOSvaGfI86JdqOFkwhedNUsrtnOkzDscVFt89DDB
	v+oEzRL/rWa1zenK4C8wHEgEDUb/EWCyylacpLODx8NvjkZvpMzznJVysSMMIcMQP0KpIAnTTOQ
	oNKkeOjbc2u8ozywbQGU4pKideF7ljcn5Z29wE143Cbbqc6LbN1GTR3IZKSH1ILXUhA+idQ+p7m
	f4QDn5JD1dVe7FPEfg7pLzspxw/vdN/IfQpKksIvLuUxfSWZMngXwAF1/I+MkQKkVEPPhLQUiDv
	YGjqYwp2vVY4bjp9ItnZDw4vDwnPGPaqMq3TESj/aiKL6YJJWGymeUDV62u/r7LA/jMy8TvoO/y
	QwzCLIAM6JuqLJQN8A5rJ9p+DnQFKjIgk2MFZA91HHbueStfsJzUjTi1A=
X-Received: by 2002:a05:690c:a20c:10b0:8b5:ef1a:93b9 with SMTP id 00721157ae682-8b9191e96b7mr8694527b3.18.1797962555783;
        Tue, 22 Dec 2026 10:02:35 -0800 (PST)
X-Received: by 2002:a05:690c:a20c:10b0:8b5:ef1a:93b9 with SMTP id 00721157ae682-8b9191e96b7mr8694227b3.18.1797962554926;
        Tue, 22 Dec 2026 10:02:34 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2efc9acsm50186657b3.38.2026.12.22.10.02.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:02:34 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 13:02:33 -0500
Subject: [PATCH] arm64: dts: qcom: eliza: fix apps SMMU interrupts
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
Message-Id: <20261222-eliza-smmu-irq-v1-1-6c1617480de7@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIADi7KmsC/1XMwQ6CMAzG8VchPdu4DSTRVzEeulGlRqasYgyEd
 3fTk8df0++/gHISVjhUCyR+ico9ZthNBaGneGGULhucca11ziHfZCbUYZhQ0oi26VpT700TaAd
 59Eh8lvc3eDz9rJO/cniWSvnwpIw+UQx9ORVu/6Owrh8RExxbmAAAAA==
X-Change-ID: 20261222-eliza-smmu-irq-14d603904ca5
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Tyler Baker <tyler.baker@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: KvH2aoEm2Z9iX6eBdr1rZ34hEXXWc4vi
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2abb3c cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=6jbKIeu7AAAA:8 a=EUspDBNiAAAA:8 a=BvXGIa1VeCpza1IC4oMA:9 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-ORIG-GUID: KvH2aoEm2Z9iX6eBdr1rZ34hEXXWc4vi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1NSBTYWx0ZWRfX98OXe05a8vXM
 Hw4CO7+DuGDd7ECBJjaBbaqfxDs9JCTvkWxf0/hmuNkQ5lBHCpoFb6n+cwXFAmvq7A1cI7gIQUW
 PkelqORY+uxZvDK79m5jyNoW/TjL6aw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1NSBTYWx0ZWRfXwF2d3qzEhO5u
 pzZajp21pp2qmO+1X6mLcuALMjF+W51sIQBGXxOHmy7OcxsFcN2sjZ+1wKT+XOvCkB5rjByIW33
 X72eimc5LmFG+TuboFi+bzFd9xYqBH7kRlMbThA3FFMpLGHT1Z7QcbSqoVj998CD/0gT/6TBP2P
 FeFBrjmjI0xzlJi7jLPQ7DWSphfaRZVCtDymbbQU6UD2HAblGgGtu00zKnne2idHkJ9yKzuhwap
 uutBzk7wqSMOlnetqyuqxxrSlhdq+WP/nQLGSOvtENDEwIpHO4gAO1IIwb0Y6lx5we7uS79M2MX
 bbVzCokOpDVQweSGdoaNArax/c+kBbPzSeRoKViFxxcrs4LLnua65/WglvLcSRVNdZzN833Xdnh
 KaZYz4VtanKfYABEfqIJgsMZYuth3bnVrcI1zejAHeIuJprRZFrff0dhHYerudSULsCJDD0krrR
 ifEgA+EbTZerWpt3iDg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220055

Context banks 84 and 88 to 95 list the interrupt one above the one they
raise, so a fault in any of them is never reported. Linux hands out the
banks from the bottom and rarely gets that far, which hid it.

Use the right ones, the same as on SM8550 and SM8650.

Fixes: af20af39fc09 ("arm64: dts: qcom: Introduce Eliza Soc base dtsi")
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
---
Tested on the Eliza EVK, next-20261221, by raising a fault on each idle
context bank:

Before, 95 right and 9 wrong:
https://lava.infra.foundries.io/scheduler/job/740245#L3626
After, 104 right:
https://lava.infra.foundries.io/scheduler/job/740245#L5633

This patch was prepared with help from an AI coding assistant (Claude).
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 9d0eacadee3fe..30a98de94b360 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -4254,10 +4254,11 @@
 				     <GIC_SPI 419 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 412 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 421 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 707 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 706 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 423 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 424 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 425 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 689 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 690 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 691 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 692 IRQ_TYPE_LEVEL_HIGH>,
@@ -4265,7 +4266,6 @@
 				     <GIC_SPI 694 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 695 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 696 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 697 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 410 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 488 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 489 IRQ_TYPE_LEVEL_HIGH>,

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261222-eliza-smmu-irq-14d603904ca5

Best regards,
--  
Tyler Baker <tyler.baker@oss.qualcomm.com>

