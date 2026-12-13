Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148535;
	b=oXBBumXb/2zZWo9lYaUchyoM74A5ugtIDOqmmI13kNDvI+VNTwnVLviZGAMSvioayarH
	 1QXt0m4eo9kYwvtwpo2WKWwfMz7V5ZOgxx1EdqQcEVDeJsurYbJJKcFPwtkStKMdxUvn/
	 fLjqMqAvT5QfUnuNrjMYO/lDepEugewhhL8Fq6JpklUdpg2jQaM06iFXp9MMpqQZYF6k2
	 w+kbChIVX0NNNiFMnyUIDXj74w1Se3A5en2fC88iT3/NKExxMZGzldH+QKGskRgWtckz/
	 M2kapGHr1nGw+Sh1lFz+VfukJGZPULh0wL9MYrqVUQVdVOdCUOvUEtQAyhm1wRQ+9eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148535;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2LsojZCabplztV3qYZfG4aa/iYOFgd4cB0K/bHyixLA=;
	b=OiBfTzLHlvc69h21FAV2vgIPsokGzQ2uB3471+DdInr5gSuENBFlELc7ooByDxXXiwqN
	 3Kb2PNO1/nJB+UaO2ZAiJFaKA01R6vf2k/hAptvDv8h8cNDlZYVuZBQaSj02UAhoiaZOk
	 Ni1Lfd2bgMKRI9PGyUNKkEDxFBkaFCk3BS1FqFQGwrXqM+A8CXlMI0qMmTrX9tzwGWlIF
	 SwQMQlkgd7RxWTQblLE0IhwQs8ZIysquBZSlvA5Q7jXAFaMngKahw4RLj54RQV9R9AUw7
	 LjYhA0/Qde9BPjTTUJdwsuK8V7LLdpPbQyPMWqaxJ146g000QTAZEssLwCsfDOpKU5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jpSrMy4m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=czsMj69A;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E884A606A32E
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E884A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jpSrMy4m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=czsMj69A
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaQn4864555
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=2LsojZCabpl
	ztV3qYZfG4aa/iYOFgd4cB0K/bHyixLA=; b=jpSrMy4mmZEQh2hLMrYKXy/XqTu
	EHV+qu0GAhRRU7ksRYc1LiWu3NCH+LRxVuTXJMn4OZIfJvIyUBjUGwIHyVTEs2r7
	JgIvW/xcpw3xEwpTL6oLaO+dnDvys9elgU5E9TRNFhyXtVcfbyDkHeCxnrOjYhg6
	ftrfsgpSfgpIf6bd0wvLSnG1Lb5rMGR3jV5kYJP7t4Nbe21v2K60PwQ7M1DBfwWT
	U8huNx7OuJdjbOCf183e3BjWxfPcpN12K9Gdm4pcHKn8M38ksrqb4FpwWXCp7yA3
	4m+sdTlHj7U881QQW/GsK767yNApbGaD6z3o6mEpjDFw046g/rvYpOzMPAA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykva8ce-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:34 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a65fca25so3220259eec.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:55:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148534; x=1797753334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2LsojZCabplztV3qYZfG4aa/iYOFgd4cB0K/bHyixLA=;
        b=czsMj69AEDjN7OfWa4vmtfvpOLylTSyvCRjv/h/1WLCNR6NRB6HWTt1C7RzfDqEhyr
         evezoyvo+9hGH459Uk2kk3def9Z0YH/oiXK1hQmO70QonbMp1VwZ8/mnILc0uQ2dsZ/W
         XBw6TophaNaV9HaOwyFdja7mbFut+nYwE2vnITVjbzyQZ9qNtA3RKERGSg0ogsUZhboP
         WMNb482opZynF3GBQSX/XcW4gf/JYht0wZEmXQsBY4fQaOQT4ZiJ8MuCkG5nTr5UhT3y
         +FnTBzunmEFrrxOD6OhL+Meg60kayeaJUFtlB0W+MlnQQHw+FWqKpBSW+EixW7ho4xXT
         xf+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148534; x=1797753334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2LsojZCabplztV3qYZfG4aa/iYOFgd4cB0K/bHyixLA=;
        b=EjIIZ8AUNmOhNZYUKrHwuaP2qx+/SYj3ZzS1mshy0qpcyXJVSnyNm9FFYjigJHb/ke
         RR9t+N4beyLaWAnTjReIa/ckLHwWJo9bbRdsYn+M2O60Sb2nekTF6k6SC35c5nIUWBgt
         VpmvK5Jw1qDLefZcAPMpgcdJIilDpfmYKtlddgXsoOikcMibZYlbMVwf5Q6/JboEaQBI
         u+ZztwVhqcrL3R0lNiXq3/0OYjAyFPwxqORT3NSJGDXbhA4FSys+5VC/9MqMdkez2HIA
         RlsBLROEDqroQxOBIbO1YWcKLLFWFfidWXwm64dzvjDtnjW54XuMfS/q7yqYpvj+h0cG
         OsBA==
X-Forwarded-Encrypted: i=1; AL+hErGA91JyOednT/ch/m7fun06BUxPxRakHMebDFEAhlGXPvKQ6MMSEQVynEs6lQJOxYKkfmoAftYSOPkD@vger.kernel.org
X-Gm-Message-State: AB4q+uEYNwUavC3yFJLC4YiXzdz/su1lE8AevaAyi3XL/JoCjxU8Mo9n
	0wDQLUnB7/L0T93HYeTU+Ex2FOYYmxNDKuiUOVLv+cenKjsyXVZj+RTvyPOowY6EdNy5n1cNzOH
	hqTSUdnITXVxXq3RmUuzw5XPkNy0Yq2Wp6lSuN3Ij4KId93VQnw2P/CSFuNupnqR/
X-Gm-Gg: AZFdTZf+U7HFVbX+cfipmz1VrvwGs0r7Pw8aQ7VjX+TQgcZZjiyw7sRj7jY1qzhEVrF
	VeebpXp4L2QT8UxrpmfL7DZDh3nznsP1raq3mmvhRdl1w2R0RvtXoh0Vddx1cnkXqvxwdlOIr2D
	jpBOL49eQWdvnZMSSPj2bV6cceTAv0Qxj4TnIF4edPEsRu8ADRsL3e2OGPLcdLoKOWYnEp5qSMb
	hv7bQ/JpSWttMavIVdNPMlBczSaxXCN07CE/i1LT4yTd0j1wXgdZS4K65QI0fnm0C+rciO9t+pC
	dISim+gEVL6spXjiTejHkdiPA9+6qm1mSErVDrtfi9rtZY2ay+9wHtZLFcbDYKvDwLZ4LXC7KtK
	OkA8461zO/qGXr+61Kmduqm3w286CZWORARjDG9v2yvcZvsJW3uroepWQP4hScUd/5g8YGj01kD
	8y+Bkd0wiojHjASgB3kr1NYgd7yiAYC0xcU+ZNa7Fi5Ls=
X-Received: by 2002:a05:7300:6417:b0:386:3e56:d039 with SMTP id 5a478bee46e88-389fc90cbecmr3336449eec.9.1797148533586;
        Sat, 12 Dec 2026 23:55:33 -0800 (PST)
X-Received: by 2002:a05:7300:6417:b0:386:3e56:d039 with SMTP id 5a478bee46e88-389fc90cbecmr3336427eec.9.1797148533105;
        Sat, 12 Dec 2026 23:55:33 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:32 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 08/14] arm64: dts: qcom: maili: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:35 +0800
Message-ID: <20261213075441.37369-9-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX19mIxvjnC+3u
 bI87uyS+qm//pEYit0nw1HJGF/AxfrIOnMfoUFwloi/5XblMA9LlvWpshxFA/87HnjqM1J84/YV
 cWzdg5DE28+CsgXskvsWZKHRD5ZsIKw=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1e4f76 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=aHFiEdbgmIEx3UihjnYA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: hjNFplRcmtV96TU_SqX48fZPZBh3iN9v
X-Proofpoint-GUID: hjNFplRcmtV96TU_SqX48fZPZBh3iN9v
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXwZxqoEKqd/X3
 OMqW4Gziog8qbXcOuXdFFj4aAXy7Zm+hxhhOdyZ98RjrTrYW8U93TEAe5VQ+IEXeEMlPAdJABvV
 JLXNXGxQmL8W847Nuu+TU79Qe2xVVJX5yT0x0tkojACuQ0EsQ89vnQilnQfuA8hibP6c1Jn1vs8
 9cU9Z4NnCClIpMSz5PMw7GlbHMLLpA3NHth4sQ3E41mrNSOMgatGcf5mNFcKi9gVunvu24GDnXg
 cSski8UZJNcsZHYae3JlINHi97w9Zf1K2X3X0ygJzb6jfhjzEj76K30q2NulaDCaIySoV+sKQre
 jyfdX1uf17FU13vbwV96JiFXU1fhCr7fANYsT54MTS5I5uWmeXWTfNJnzODvTt70xNmFSW2Gc7J
 lb8TwdaT4XjbPZJB1KbjQOt+JMlGzEve0Yda4cBNby8y2wSLDAf0AL4awycvLHdwuB+Lveu79Jn
 jL/TLf7wGPDHXCL/TAQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: ba8ab2e12f9d ("arm64: dts: qcom: Introduce Maili SoC")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/maili.dtsi b/arch/arm64/boot/dts/qcom/maili.dtsi
index 081cf052c77a..b67a9d14981e 100644
--- a/arch/arm64/boot/dts/qcom/maili.dtsi
+++ b/arch/arm64/boot/dts/qcom/maili.dtsi
@@ -5725,9 +5725,9 @@ compute-cb@8 {
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 
 						iommus = <&apps_smmu 0x080c 0x40>,
 							 <&apps_smmu 0x15cc 0x0>;
-- 
2.43.0

