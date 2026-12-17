Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533427;
	b=e4ww56mKTcfAIrftbFETYBZ1i8jzry2bNDod3Kq+bz0E9Dwg9w/H9tl8SeN2lCE7TS6F
	 p15mv2w68f/FhivKTrqOqH7ILlaklxnalichMgl+mjJYq82mRT9A4og1hayAYP1OFM9fn
	 ze5vK/4yhSpZ5Hc0k8ykIU0mo4+VrASnejpoGyhceD41l/b9z7sw0JUS0P7vCThBgxMNl
	 U4ZitezdSO5683F3yLL8AkPJWZ4UdUuFPpq/yTkPRvunUvjK9YbxXVuh9acHOK+zj5oet
	 xb6ZNIJrjMfkuVGMjst7a8OPvZh0qO7TZyuztX/Uf3XWSrTmEFsww4a/xmcDwKMl6Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533427;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KTCB78vctVz8KoGTundCaPrWtQcq7pjRyZQbYb5e/Mc=;
	b=WLLSnz20G13xxA/OGvAn4V+wM9uKzejBM9NuLqkxssGF5BBt3JiyIsy0Yw81oWJX8zzo
	 guLCFdWkgaRJ0VRCUZthNDy71IIy0Uu1tGou45LhoBFJ3Nm4yHnAH44ITmUxZR2arT9Ut
	 t2podiwMC+wImfKdX9T6Qa8+YkjhQSuOA+jbnE9ovgRf5YTWnI1hb+QYz0E/6csRHtL3C
	 me1MrZ+6KFWsjpKlx1ojKWH14t25tyPLxbXPdpDn+Lu9d/ywUHz/PEe7uBbWNsPs64L08
	 DL59JsqLvGfe210b3fwOHJCPXbD5182E6OrBbNO1C3aZFmuXno/N9rDpaFi3tH6iouA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F4RJVTNh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="iaE4CV/h";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 464B9606C98C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 464B9606C98C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F4RJVTNh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iaE4CV/h
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8YSc3696632
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:50:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KTCB78vctVz
	8KoGTundCaPrWtQcq7pjRyZQbYb5e/Mc=; b=F4RJVTNhJQhzfJQtMVvzPo+xKit
	Wkndaml9q5svCG1vfECQw5KV385hUtedBfKe+A9pWbD/aIeFIbK5XkIB0zBX81oQ
	D1GW0eUV4CXSxVB6BSLAl5OXacJILWVX4ORDv+GFGTIHKPKaBh6I47JKS7UqzQmK
	Ji+5yGnQphiH0jg5Na7SSPC4zOVV+lFKIR3JTOhcqB6lEuzmDtuwYHaYyhyAW3l/
	Cez8hDXavExvpXjOHYxwFzYkQ1lv5grTAgKNSlilVIdRAiWCK0KoD7+0ru7ZIwvr
	cLIsVMCOFImx07OcfiXHrUHAoPeMXwGyzeL/Gt6KUvEGzejt+z/M4GBI+GA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhjws5hk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:50:25 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0ac2d8225so10199595ad.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:50:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533425; x=1798138225; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KTCB78vctVz8KoGTundCaPrWtQcq7pjRyZQbYb5e/Mc=;
        b=iaE4CV/hQ4xishORh/8aLXxSpIpehSi+kS7V3d1GqJRZi1k8C3RHPmONtdWO2SzOvq
         CpOfYKlrBWdoQGXfaweuwYeBiFpiCmV/Y5wWbkEt8YS2JwdmtA/4Y9sk0tXQO6TciNAO
         sBehUcnHZ6vbT4Wkfwon6Xwvej7G2EejDhtFnRxqO0v1rSRzkiWLERKtFiJmkBnL/CpH
         2Er16nfdrjofNoCrbRhO/Csh5bEaysOA2SQAnLEPuRvsrOJPFUjdziAUyen5bL1I9L5M
         cHPVj5W4dJ+g6iOBYv7tDKAL3EO8sMEPs3/ZGTUjo6cHbFeoSNsjVHaMJKzY6wXrcs5r
         kpWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533425; x=1798138225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KTCB78vctVz8KoGTundCaPrWtQcq7pjRyZQbYb5e/Mc=;
        b=PqtPolTmxI1CSQi/uctDBkNgn6qFCs+zbE8r1Ybel2NljvCosByHDorxWMSx98tAjk
         n6A/rMZbYib4oUuIY2CF8cWhxtR7zgVaDZsaTyR5Yfy9gkvGfIXjfwUyuU+fEh2ezpur
         jWdObCuRJSD6UJuTEq9Mb/KqxKrIGQtv/fyCZIc7WRdHmGs87NMqKGjwecFJGSkhMVfH
         fqZxyUPhjG6rqP2QUl0ADc6lczhiXGnhqqci7XAuF2j0ys5dO6S80BzNduj1UCxf/4Sr
         B/63wJbJH22t24wBLWCUCzIcniJOVnlegdEIoRR0L9XTXyn3RvI1vwTUyQ3yHMEnLVrb
         xDQg==
X-Forwarded-Encrypted: i=1; AL+hErHv/KfLYBugOlLCKAy87mafiMApRupiE1Z2c9wPEI3vGC6AOYZIw0U09lubuE12OHfbPweCs8HyazRP@vger.kernel.org
X-Gm-Message-State: AB4q+uGM4puGAVSWQ1BPurQdUEfgGKYgFMqoB3O3I6Mx9ccu82zckL6j
	h4fzTgPMxz8dnNU/zUG4c3/5WRBfGdRyN3YUhfbSkm+2HOcjgc+AyhstghU0z0LZ0KqbLjevHzb
	OAbJwVSEJ47Zjn+iM+IiRMTa55yUXDt4qkxcSvirruXryXsa9emSDR5q2DPkjhMfn
X-Gm-Gg: AZFdTZdNR1BOX9vtybO9qyGjtmHO5xr4YK1lFjvB0bnP50PcrqtvQ3bepd+QTmBRPOI
	xKUJWdEAIrlB6hu1ldWGX/JFjPhbkBNJHKBr+ISqmNhJrHLzUCVwFK98PE/UmKl3olfOuHGX+9A
	mm+ZCtwkm4XSqyAY9knOxxOJwA8/O/nAQl4h/qlL2JjoCfZPeacQK+raynzUBb5fyx3dVZ4Of/r
	ClslTanNqtfks2KTFVb07n42wHvZ3BXRXlZjmUmC5pkfOKJHNlB8jhof72YZbV++X6O4Y7g/tDK
	GIs7PqPct9otXK6IQSsxJD89Y1ZbEawdR/NZ9ojTO3T6nJmtdXYlOMdo4BI8ioPoo1L+VpPk8Ow
	gT67rjGodY+xLW8l9aypO9nJYjq6wEjhcaCnI8ZZVxEAtxusyXzQFs3eq3syjLoQvfiMoyxd4Be
	6JnM53dgmbXisO
X-Received: by 2002:a17:902:e5c2:b0:2f0:30ad:b9e4 with SMTP id d9443c01a7336-2f548fe8ec4mr26554455ad.53.1797533424956;
        Thu, 17 Dec 2026 10:50:24 -0800 (PST)
X-Received: by 2002:a17:902:e5c2:b0:2f0:30ad:b9e4 with SMTP id d9443c01a7336-2f548fe8ec4mr26554225ad.53.1797533424512;
        Thu, 17 Dec 2026 10:50:24 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.50.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:50:24 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 33/36] MAINTAINERS: Add an entry for the Qualcomm AV1E video encoder
Date: Fri, 18 Dec 2026 00:16:21 +0530
Message-ID: <20261217184700.2460913-34-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX0vgbwADptgFH
 QElVxMk2Vft/M4lSyxWeY+ERYfDpG5O6zacVrvAxBvCDoyjYkPcvkPmEVDs+Ux5AxJZZEzlDIwr
 8G2yX1MXzWDQIuCfM5CuBArKgKhwKxA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX/6krN1O/iPvQ
 QemTq//NVQp/HZ8wAND26TD4fx22P8YXG5PO9zjiFZuvd5Uzj1UJPZkdHjW2PZnVbGYpVzelOpE
 xaPsZtdcXRyx9w0KPAYEccvWX+z5L72UlDGSi0ugX2xXgGfBclDdb3IdBu9J2/OJRO5ih3PP8RI
 Nq/UuSK5sRg0OjF8eoGjyaQsQmLhHXozLn5a7wjAJ7ZrKcWN0siWI2cX+Q5oW/PmqJi9+77yFva
 9wk57QjODeyQg9aaIynTp4XyzCHR+xXOViPvDjItHtqGRY4abyQkUxh2G+Gp3rP4kBenLDGwmv8
 lqzq7XUWRZZiS2MGUCqS9NZcOd2GDk/sQ/0OBu85hxPRNCd64cvMU8DKvLBYRQU61iDrJ1cqAMg
 83NIwok8wOBdXDjsI1PBoTOWe/AnGQzPFvxqors3x2Y9IgKrmxOALGc7ymocWWLAxlGudoi6NxT
 tUw105srViZBpoidmkw==
X-Authority-Analysis: v=2.4 cv=JeQpPkKV c=1 sm=1 tr=0 ts=6b242ef1 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=j8Cu_9a8AAAA:8 a=1fOjjRI6dswQx0cew7MA:9
 a=GvdueXVYPmCkWapjIL-Q:22 a=A2jcf3dkIZPIRbEE90CI:22
X-Proofpoint-GUID: LHcLbMvw2Ao8alvrJqJfWEpXpN8_BnxS
X-Proofpoint-ORIG-GUID: LHcLbMvw2Ao8alvrJqJfWEpXpN8_BnxS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 clxscore=1015 spamscore=0 phishscore=0 malwarescore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170074

Add a MAINTAINERS entry for the Qualcomm Glymur AV1E video encoder
driver and its DT binding.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ba4249428e52..ff1891ba33b6 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -22878,6 +22878,15 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/net/qca,qca7000.yaml
 F:	drivers/net/ethernet/qualcomm/qca*
 
+QUALCOMM AV1E VIDEO ENCODER DRIVER
+M:	Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
+M:	Vikash Garodia <vikash.garodia@oss.qualcomm.com>
+L:	linux-media@vger.kernel.org
+L:	linux-arm-msm@vger.kernel.org
+S:	Supported
+F:	Documentation/devicetree/bindings/media/qcom,glymur-av1e.yaml
+F:	drivers/media/platform/qcom/av1e/
+
 QUALCOMM BAM-DMUX WWAN NETWORK DRIVER
 M:	Stephan Gerhold <stephan@gerhold.net>
 L:	netdev@vger.kernel.org
-- 
2.43.0

