Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869156;
	b=MhglHWFSVXpugkTA58IXVs+9pAlnQxhvtTwXWgWln6TxlWP/ZKmiyhCwXx/E8e+Fb18V
	 wEQ+61lO5qdhtbrQaL/MntxFo94l6EC1c57Dj+f0KtznkB5JKD6EmQuA+ufBdTyiqK8n2
	 g6+HotqAUdFIRon/ObWjAp1BXFVLJVHXiYCdbQdGLxiH5dXNQeSko5FxBIDCdn6k0+hi9
	 ydxf0m4XzAa4U5JhgkzltMdRVMqBGY4QP4fIwhSbDMQ5KWUk6G2wCvv84NzinqPTENyr5
	 iDa3UzXpOknbgORtrDYen+KYAkT6/eU/+SpjejlGl5dIlBX/t9U6EodxhyubT3nSNJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869156;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dnTfJC5XEqfc3T1R90W7ZvGd59yng8+kdSX5FNJde6w=;
	b=eKPcAWNPWjTWG/ObL4eUpMKWio6BeYNDWU67XXuHXfhFmkgrN2vQxwfpHnw2hhE2bjay
	 /MgGuR6rGw2CpO742Rfsq1FOmKRk8/hM193KPmcPliiWxg0Rwu1nzphWw0kV3aY12sENs
	 1LlNHMTiI8B3FlyZZmgwSTplOlOy3sCLUulDIkoHQsNZUh2ADhSOAlWH/8RH8fzPouEvX
	 4nvElg+jxr0yPdp5WhhLdMKevCe1reBdDjEXSMGBWXbp9sPQhhbH451RYm0q6eyGUiZ4K
	 rCmxwQK8d9JZReMN1C2uATp963ZRpGrZsqX+Tib8jxvdxLRhYwSFUySaTgRDh7mkhXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G5O9Hxkl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VXNg0KMd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A58AD606A333
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 16:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A58AD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G5O9Hxkl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VXNg0KMd
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQKda874430
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 16:05:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dnTfJC5XEqfc3T1R90W7ZvGd59yng8+kdSX5FNJde6w=; b=G5O9Hxklb/3PNTa2
	oEzxXr8VYy83SPlZQ4v82czdL7LBmlQ9jTiRw6UDwtI/CT4GxF9Y895bYAA0Mblh
	uRqJgi2qBQEFXl3IqMNpbaDNF6XmfcnszsQTnaV/rmIHyfv0Zpn31AvB3ew5FbCG
	aajbMWqACG3em/MQGLNxfFSo+pnf1uzeEE1XH+gmtr1/FlM1rX9ODc2VrW/2cksp
	UpxymqXlsRKtsnn0rn749Vk67E+MxcPzJOH4Zu9GDetoeJF4yxP8V8baVlSNMddw
	x2BTJah9jbDfYtgcffeuG8ZOXylXNfYC7LVsTunWhsEXr8egOI5+xjeWbpndhjS7
	lfKAaA==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu11mp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 16:05:55 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b7c13ed6a6so3321357b3.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797869154; x=1798473954; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dnTfJC5XEqfc3T1R90W7ZvGd59yng8+kdSX5FNJde6w=;
        b=VXNg0KMdM1rEfqZlJAxuEr+ECSxao9+bphlzdvkpMnn3bMGLi/3wnOtoPR+xzXCfkk
         pqbwpnBHW7izg102uX/UVtI7gWl1rpW4JUvRERQuqGlsE1Wvo8EBbPtWhqGiLcbrBhZT
         wxNXVsr1EJOUaNje/aWKu0z+U70nNAEUOLSe0MPEDvRrdiA9Ot/rDbzzq4YOaGZidGnz
         4G8LojxnlJ87xgw6j702W2SJPtwhVfQsk59NjPYKZXqmhqMXCw/4tJVuKk7OhRvGgnRq
         v66JOX2wpSy3kwY8ROE4r5VPZep9cXAh++hQDN6lXcJYVSJPuA7RcWXDpNGncKbulkge
         LCIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869154; x=1798473954;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dnTfJC5XEqfc3T1R90W7ZvGd59yng8+kdSX5FNJde6w=;
        b=AIkvJoGXbd5C2T+taiWWm1Q3LNQSvxBSGXNw4YGBlPQVaYAb04/mjxmiH2f40uILBe
         0VPU9Xf7Ew+KJE7roF7dzABFiT83/RZoyxiOLjFDEpJ/e8YJxml4Y4MmRJaeXC25vaDZ
         VTWO4VAAHnN1DFBkMR4y6bNLxmHaEzy86XAJoOsg5ZUznwQ0WZVWr27VVogtWH2nh8E3
         +rGVYZCA94RtVernrnLVTTLuyU6QcZUEVH3NWChu5vHupgiJz7nC1e3o56YTZ+wuNN/g
         gs66MFIGHZdcMA8kKQNp54QfMCk3gEZh2eZiG2Z9iWTSRTgLTd1LgWancJZv2Huqxewu
         phfQ==
X-Forwarded-Encrypted: i=1; AL+hErFhs3gkOitmsMJlzJvSlkL6Qz4w/a6/H5XgzBbzczTRUGlxrcNhnHj5TJaKtMKdNw8PflkFQjP0OZad@vger.kernel.org
X-Gm-Message-State: AB4q+uHiVxSfasmGTR5HI6/mihlCKGlKGmxcXC0WjgnFkiHVBGOQUehE
	/kLfBTTHQaoGNq9kSWnhm+SWbPw46BaZ/zKydJFJLr2p+8PsbfIbchBlgbQm5JUdunORyULJisI
	GGlF1m50ODpruz9rIOkqn6uPux+jxkyy44OBw4T0YD3fQamjVGJEE+ir1Az7tiqfADFJtdj2N
X-Gm-Gg: AZFdTZfG9/Mm64E79lrgtpMKiJhlXANvG1eBXNrZ4on9V8tKqG06EUs+eqn+KMcCE3L
	0GzYCXjCxKlqOTezAhixS45eOblMawirQYMCbbzUK41PCNjeyEtPZJ8dlnSx+o+5X55FucjQkpq
	2vjHjAV7enz9O2nSzZIBOFnZMCdTD7EDewywtp/bNI3zsiFRe6yOkzh9HKkg4JST1Ea9i7iVjg1
	L9AyV8uJN2vKi8ChQW5jxagd+qTQ0lwuDjKWANO05bWezUxysBChsa8TMAH0b+BITFXzENlH7rZ
	AboDUaUPq6rAnbpJlA/pA8WFuYJv1OUbz6JKKIchsAa7htB/OxfpZPxr3nVVfSBiZX1+HUiFhUM
	u4BxYiGCyj/5ePb3D+ET36vnPjJtvF1HBv0O/SHyRbcb9eTjh/zj0RDWpsV9IdtVc3ieQWYZf/5
	HKos0kTxa4iTCwXIGbtHyKy9+0z50Z0vEqVNemkqLmVMBN9LzhWdJPeNQ=
X-Received: by 2002:a05:690c:300b:b0:8b4:cc06:286b with SMTP id 00721157ae682-8b911a54da6mr1510997b3.21.1797869153677;
        Mon, 21 Dec 2026 08:05:53 -0800 (PST)
X-Received: by 2002:a05:690c:300b:b0:8b4:cc06:286b with SMTP id 00721157ae682-8b911a54da6mr1510717b3.21.1797869152774;
        Mon, 21 Dec 2026 08:05:52 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8eea7dddbsm27641537b3.22.2026.12.21.08.05.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:05:52 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: nord: add the missing CRYPTO0 stream ID
In-Reply-To: <ayjQXbWGSF0i1vPW@QCOM-aGQu4IUr3Y>
References: <179774152738.10793.9216951725057115256@oss.qualcomm.com>
 <ayjQXbWGSF0i1vPW@QCOM-aGQu4IUr3Y>
Date: Mon, 21 Dec 2026 16:05:50 -0000
Message-ID: <179786915085.75427.12696942905916941345@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzOSBTYWx0ZWRfXz1M9i06akjul
 CEaVBFIx/pcPtRbu8Q2FmYdWhHedfjhqLFUpZx+vqoTLreNYRek4YunnUJqQGsPh31DzDNSzBnR
 pWjVs/E4KBAiRA6iuJhk1av1wQv4VYhteiqkZYDbsUb0hUsDsLb5sQy1FDlaxTnqbKP0S11C5A5
 OvOhlHtZjJgH0FFigqGMk2WkZWbi1k3t9JbheD3jF4Kscchsj41TRrGH34V+evianC0W0EKp6bz
 4Y6wkEcjCwUfSqfVVy7SOfJ6Kr2s1c5lVmAYwarlJfQaAmSBK2ty+s3m/Y6UnmQgPK8HgbUl9mj
 kvq2/wD/bXSCOtVjIzrOQYbtksBvsCt3ZCxHFdquaeNbs/Ji0HQ+Dpq7N9NcXixI/pM7u3N/08z
 +3Ai9/gO9XevqEe+0WEPNnZGglJB7XmKY5RVRBksEHibPeI5gbPohdbxHgnlC5/kuqr1x6Y2HpL
 iW8WnHu+ykMg5o63MOw==
X-Proofpoint-ORIG-GUID: JkDAvjPhZRLzJvpy3XigRbaCBfLy7VRz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzOSBTYWx0ZWRfXwghoD6EQJPnr
 PzdwJ9y9KZI+zP1SjX54hGpEm2Lgo/sGWpIg9C59V8j4HbZr19DBnavt/XpnP2qJSLV6i9HFBDe
 a0RFKmaDw2HLyZi1V+1PAtokT+FApfM=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b294e63 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=spmqdxU-nbj4aHTEboIA:9 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-GUID: JkDAvjPhZRLzJvpy3XigRbaCBfLy7VRz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210039

On Sun, Dec 21, 2026 at 03:08:13PM +0800, Shawn Guo wrote:
> What is the setup this reset is seen? I would like to reproduce it.

Nord Ride embedded on next-20261218, with both meta-qcom and meta_9_4
firmware. Enable crypto and cryptobam in the board dts, build QCE as a
module and reload it with the algorithms registered:

  rmmod qcrypto
  modprobe qcrypto do_register_algos=1

The self-tests push the first request through the engine and the board
resets right there. With 0x1681 added they pass.

Tyler
