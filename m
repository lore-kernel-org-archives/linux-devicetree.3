Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649606;
	b=npGNzDUk8hC4REvCgv0Y1xs355SZeSgR8NMT0EXdmrpqmPGML5ixfYlabnK0QT6zOOjy
	 EVKzLZ9O4lYLPD6bBRC4bY2wNSwPMgLscWvpG0Kf+js7QQvqdWguDuCbAPhwkvnxj7+9g
	 d/g2ay/FCkS180klYwowp9XpO2HbRqVzc1kSeZKX4xKY7GkPNJkPbjOnYSI6wn1TowFVC
	 9Qzy4U2kPLHH63ImisPjOeGlxT4koSz3WB7pjsMEHyx2lQXmEAezGGmCVKQXljpcQmZHt
	 rmSpwdYJzViGoaN9eqxUnvgW1g95n9sgxCsRTQtBHiZndmOMlLuUtsvI5vFvZU8cxgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649606;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CGW19kiMxZQiqBzNOM8ZLxf+nV6ZwlX3ar1KYXV/Qas=;
	b=NLIfpiPqqher3UvOgxo16Zoqnpb2W1+hQsps0M3y+YCagIOPGNlHpTgiT24GEQsCEkGn
	 5DUj9xF/0GsIUm68HGxWBkFwwhaZlmv4jdKTjuv2n4BsxssQzLCTFDWtWBQItjnzi2wCK
	 ldqMGXMDv7KDJDQMbvK/3drLDa9jrR4bNc25LhYRjYRdMtnY1uVYA26MMmXxveBwIqDgy
	 g32aJolpcwfspkkkZVmw69PzYLC30am2nfKJT7v+98l1t7WXL4SXqXvMFpea4cMXj7qeS
	 GOcNt8cmACJ2NzjfNBaDr+vDcQsqcR0mLNWsomnJ7kS8vx4/cTrx4wRF70ptNFNJ0Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VGrPyMhj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gMWPN4p8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A7BB606A68A
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:53:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A7BB606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VGrPyMhj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gMWPN4p8
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGq9P82675749
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:53:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=CGW19kiMxZQ
	iqBzNOM8ZLxf+nV6ZwlX3ar1KYXV/Qas=; b=VGrPyMhjXAoJAtWtUeP9CvAraAK
	gf46gx/IN1Nfiod31NWD87uQUYJTwgMoXEt3BQbKixSjI2Y7CXULQFxbIXWC/Bt+
	NNZycDkNYSHntpNibhfXlszZMA0nu29BoaCmolHmSGcmz29wvMoRabDGDQZb7rhX
	DOPpO1sBkj2H64KMbm9FzW3JY0GQJnLdFAuMSRdUcbAtWycHh8yZt0QbAJDDHl9v
	t1pRCa0Uv1eblAKSJdpFZ7VAf5Wy5323CooArWHY9WLJTpT6YXmnHuyiV00q/aGc
	Te9kFoflsQrfRvFoGazldOespNqRxR1++C54Fy2/NkAbqSWLdO/iKsXZxXg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm3eu4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:53:25 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f2ea96a96bso677464b3a.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649604; x=1799254404; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CGW19kiMxZQiqBzNOM8ZLxf+nV6ZwlX3ar1KYXV/Qas=;
        b=gMWPN4p8ZWX9f5I3eD9JdUtftNM8+BdHDdyqK2fHMb0s4EpTsbYc40iy/vN7rSnvP9
         HYkGc5TnLkRqYjHIrx/84x3RGRl/2IDZ+FFtKzmsMuKhvLr+TvcMlLI7B/xB+cAcyG1K
         3GPnoKw9bI2LGAZYCKRYiN6H8HF/hQ6Vg/dNjqiVbndajE4OxZ59/gzRAn7mJ0Bm48Pf
         Jd8d2fsWIAhtmrVqemijq3ZrjXDBBt4zMcQ3JdPBxd1315IU3I99nZ2pA5j0iZIQF40P
         yBp+xPcVOxjXuFd+4Bw+YuwTOrgkj9rNDMiSytitu4zkavcmW0buM2NJGFoOC7AVwrow
         9BzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649604; x=1799254404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CGW19kiMxZQiqBzNOM8ZLxf+nV6ZwlX3ar1KYXV/Qas=;
        b=VNgH98LzAthcT0j+2OvZ2V0NcZ9dokgOGeI4RYjM04dmMPCbUw2r59L1qcx5LkjD2w
         mDwauTPRcGDclVPRYvT9qOJDBX5Oa/PwAwqRAR4A34Jad7nYxfwlq+9Nwiedj9NjT7Tk
         VeY0MS68PPtODMVHd9iUVUOQbl/DQI93Mps6hyjBjJH0vl+QwI4svTdtDDk9o5OB4vl9
         oHZmyAwUhUfQWmaKH6/JpSvEGuS+1YbYGBquVsG2f3s2a1gErCoKQ821pq0k8JOGTySS
         +dIaF5azw/6B+++vlhlp5dREOuTbIMHWJVq392fQjHLYu1pOr0gE3uGfKtZm84MSf5GC
         K5RA==
X-Gm-Message-State: AB4q+uGJxOUM7QmFtdpXIPBaQPkb2LfulUZplmwgl4b0i/7FoDLjoF5L
	YbPhwWsuiv+YJ9AoLPeFA6PQC4zqggsfAYM3P3BbHMfT1VHla+Mo1mgsXcHnp4nO1GVXmZMpmh6
	0hAW8H4zCzlmfQlXyO/+UYwZw9I1rGjY3oufSE0dyCkw5exexqa/5PGI8uICiIiuOp8+eANBSF7
	U=
X-Gm-Gg: AZFdTZdF/z89AKM2GZXUIiL50KU9BGfkU9oeziOoKvbTcvvifYAb/TjWqNzvIJ4/uaH
	o9hRzkI8gUBw7QD61Hl1U28R6iE+13p8RJ6IF/0vJqiQEFTPQa0ronbMGYPNS2KmdOfBVvLiff8
	Pek1YPkHFfjcPJsFm//4yrUa5MblGOaNb4/4Q0IJq97s57MG8vHuqBmvZp8YmPt1OILWDGLY77N
	ZhdJPhH7Hyu8uooUFjkgCXt5L3786Zv7tz8nvZFLM5MJ3k1BfkX8dcVnNZa5HruETJINakmb8uV
	UwDsdb0lYJxHuQMGsr5cp0bG7DBBVDpoou6gq4grq8p+Dk+vY1oHUSWSSaFYeHzLsj1wVBKie7I
	hNdN8Ri22KMfsHnUoiUgCqY1cIEy7sjADbMP8yBqFP7CyPClD7IF98GvjYxjgJgI/921Z188rvy
	tbpqcjYWmaIHCK7dGgwYny55aw4sFiWPSRctyaOq1nUsKEsEgkY+GhKoGUDBYtTsaV70WHqiIWr
	xA=
X-Received: by 2002:a05:6a00:1254:b0:8e0:647e:110d with SMTP id d2e1a72fcca58-8f26fc01d9amr17729596b3a.17.1798649604087;
        Wed, 30 Dec 2026 08:53:24 -0800 (PST)
X-Received: by 2002:a05:6a00:1254:b0:8e0:647e:110d with SMTP id d2e1a72fcca58-8f26fc01d9amr17729575b3a.17.1798649603526;
        Wed, 30 Dec 2026 08:53:23 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.53.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:53:23 -0800 (PST)
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
To: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: [PATCH 7/8] arm64: dts: qcom: monaco: Extend TCSR register range
Date: Wed, 30 Dec 2026 22:22:38 +0530
Message-Id: <20261230165239.3626774-8-ram.sargar@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfXx9AGulK3Km/y
 mfdF5ziTZ8SzHVGrkAbASunUjmEbg5xFn+OgoxZeXKj2LvYPYaEpy3o8TzRasxvBl05Mq89VN7U
 TTiyu+IaG0Sp4Vr/fV8/EiZMkSoxgOw=
X-Proofpoint-ORIG-GUID: EGWfuELl3lMEjwiKRBlQqTl-USg2vlu1
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b353705 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=NwvaWw7O6pXfF_AsCtUA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: EGWfuELl3lMEjwiKRBlQqTl-USg2vlu1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX3bvzFOmiwLHd
 WRKRp/49fh85JnMqTX1pFUPasGslHBlsbYgcpwAv576Utxo+kUNhaNjm4ejxcBNUgNkeIndGpiK
 2N2lI1dU1V1W6f4j9LjzMzLZSuGRVLekR98W2ZtGWaG3WIcdiu0O41tpAcEqXvUKUXaoPLiOu8Z
 +zI1wpCf7pWt5LfhZk2gEbFnvCi8/AUSw2b6UOObC0Jh1x0ZzqJuOKUWVBfTqHgfFFYhwa/lMuk
 atmpbVNuRMNVn25jkVFLKl9Gt6KRybJEKg85nUyDVa/TUS/7hg01SMRzulpL0eM8tXrhNVEJ78C
 DlXlxnzg/OPqYHXPedglCCGAccqAB4sdHhjPu67iy6Du4W4GSpwITSwNa90O9x5x36C4K8WHalH
 6zTYHng/LLNjbb336xEXxMti3tG+S30WOBoTofM5zkGeew9pkWGeFCRDZcfn37hnzBlBeOwRhBP
 2hvKcr/2IkHtcuJtLFA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

The TCSR hardware on monaco includes request and response
registers used for milestone communication between the HLOS
and other subsystems.

Extend the existing TCSR syscon register range from 0x30000
to 0x40000 bytes to cover these additional registers.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index 074915ed2dc6..a5423d1be517 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -2838,7 +2838,7 @@ tcsr_mutex: hwlock@1f40000 {
 
 		tcsr: syscon@1fc0000 {
 			compatible = "qcom,qcs8300-tcsr", "syscon";
-			reg = <0x0 0x1fc0000 0x0 0x30000>;
+			reg = <0x0 0x1fc0000 0x0 0x40000>;
 		};
 
 		remoteproc_adsp: remoteproc@3000000 {
-- 
2.34.1

