Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328031;
	b=4t/QXkZOQPtBvdk41b6ddWdw6pt8cMWpsr3biFjyOPh88XazrHSt+5QlBAZtaO3B1YbB
	 hK5xvGkCjGDt7oqHNzjrx5LA+XtbknvhWH+C8LJHmfjxoFqObIq8RF/0Ga5hiCwzzP/NI
	 W3aKzQ/DH0bxaQmeX5YzRUKekL2CIg+F0wV4UlV23xZC9842e2vDEYh2tUusiV7kwSg5K
	 R+GKtPh6iB+ETfMejz1MOHKLLYAgy0Nai0bdU+PcHWXfckLQIFmD1tAYklDN2NDhcifXE
	 K0ogm79TLoO3wKbllH1OCa7IKmqkzfySrM4CB0CBP9jsxNhPUuZxyb2OuDFoWyLc/Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328031;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=;
	b=ojsDS9OqmdK7urjvYGVgPrzDaXmLzTXMKuxlb+a9RGncqF1GB074jELwVtGuUFrpfSC4
	 h7vSJHRboR2ci8O2obI1vA56WAiIzheK5yIkLkx6X9lUYTuLOV82P5fgW2UHCY9CWaEJK
	 Z2IYP7g7aCN++nFx2vG7LgJAGhyukEtgcnRK8t2PIfxon00X3kAwBXwrZZZblK3cxNjBu
	 /EOK3yq2lwbSejfpdP9PBTauLtczlFlV4aiVDYOi0BoWzxeSH1l2I2fDPItZhLhHnTmfg
	 Zl9QWSJhyz2xxc/ig+ChOrT4CaSXaQl2A3ueD5KoSON7xI7FL1a1MdrisGVzQq36QjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSRCJ0qy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="S/q59zJY";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BEE1606A699
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BEE1606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSRCJ0qy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S/q59zJY
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nHnq1748840
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:47:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=; b=MSRCJ0qyZmPy+DSu
	oj5kpeENZGagHjPhDJAPPavRkU9TuMMz0KhaGRHHKgMjS01im7ZkzAxR2sE5K3rI
	n3HcPhpHMLqc2rTePGWmbT8IBSN88o2mvyolUp09mryfsa1jRw0GTEgWF0qnI+y6
	OloLpQVav6FMhFGwbGkNMbtZAIHV6EwbG8VBf4B5SV42xA8PZWj9vMeV8xVaeTcH
	ac+pg3Bywyup7soR4414IvWs47vbP13GXkFVF7C2v+qpc4XbPUvnqyUWB0DkaDto
	ywWaaMVSwSfldhG81dE1R9l9wTyrrRHB960yizDpWcIMpc/uvAVgvD6YBUwxXaTd
	MCyOPw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma0svj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:47:00 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dc507006bso1506241cf.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 01:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797328020; x=1797932820; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=;
        b=S/q59zJYeT6lO5rEoN/B7yFg2Hti7V71+Jo55DGkwuUZroJsxZ2NEWNX+FIum3xyUq
         tDj5f0e6q0K+4/p+P/ORZxGVrHg/o9TWbsS71gR74CLIPtZgVO6TnOGMoVk0smTtPh6W
         ES3U353xS8DukuKhsnib8gfQxnb9W4Xg7kBrp11P7nzo4p1ZkwYNwMO4XJT7rIBxXzf7
         5a4ZJBBpu5SqJYHSCP85RIY9+RaQjsXx4ZDSSEnIDaPCd6KqBLGoVmC7DThLgLdu2/YY
         DZ2yhBdtKztPZ6toeZMBog3EzpUSh7ZFJkj0pCfCXfs1BCGF8e8ASNINeAffbl2XafEW
         XpeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328020; x=1797932820;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=;
        b=2uu99Fwhzhvn5XMRJdlFuZqqKv6HXvqFpIeVxQF5VOCB4vHg6zHDswcz0dccixoRru
         ceV+nC6wY0LanaiO+UG/7NupupAzwxO8IykxZn1TazjkdXLCtBVFoUmtazpYJZ4WtILo
         f79jCjIaccFjVp+GRNnJPyMwzu8SByBZPbklNq3LLycrp+nlCQ13XKQ70QcyJ4uQQtgp
         /NkgceOhG4x1q0sbp9NbNGNd5vNsd4tQrX1paekOPWQOSNP+boYg48vyOE9Ms3gvMic6
         hmtdaQmFkpBV15hvTFoEEvORIK1B9OIpUhyFcpS90x17kxO/b6pdwa28LwBCFkb9xDqb
         0zFQ==
X-Forwarded-Encrypted: i=1; AL+hErEt4T4vNtWRDxmQl3hYfnzwGoRUc+2l+CpkF13bC4yWN+lAdkAE4Bd+Ymb2OiJUFW7ocWWit0Iprngz@vger.kernel.org
X-Gm-Message-State: APuU4Z902SwR8WqLDWctOba76NeQiwS41jxX8aOrRkJTx+3sY29VuYj1
	d4cLU+/GVafKpSTSyWMwpuHWRvlaTmWObIn8ER98+npSyEV3dlsRcnN6UxFU6gdigwADC14v6eR
	N4tDGWuJla/Tny+NEpMQTpdD18hBF02YOizCFUL94nbTZVGXHEH7TDMTzRpgG91Vb
X-Gm-Gg: AZFdTZeh+V6r123DEoHEmnPHq8b0GvZWtT9OYJRgzvQ2b8py3fPflxCG/QACVmGNb7n
	i09f1kfsdEqRWO4xtXcyqIqHBMmxk0TgbxqmACHip0z6aaxsZO3jN3wfAcYtqfmr8xosEQqloqk
	ZAgbIiRxPFlN7GZHQP4G606nV2e33bMpehg2pJiz4CQPn5Up3120g5MmVa0eZmLpg/z88sAoX1C
	JQUqBC9YH0LIKPBPw+pK4IwbcQgh9OMGCOXYYhPFMEEi3kt2oRnDzQT3a0kKz0k+rMIGtFkxx7V
	7gTmVBSEN9xb31OLQP85yJhMr9sakWyXAFkKI2aYfjzAIrmqZ7SDN9zlngBTSeOAY+EZ8N6uUHr
	OOL+JXB2MJrlZZSc7zqdVd/Mvz9YPuBTIAjhN3um2aEkKF0a71EPAX9w2wtogsLnWXiBWYIk=
X-Received: by 2002:a05:622a:4d87:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-5602ff82c0amr35945941cf.5.1797328020091;
        Tue, 15 Dec 2026 01:47:00 -0800 (PST)
X-Received: by 2002:a05:622a:4d87:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-5602ff82c0amr35945071cf.5.1797328019478;
        Tue, 15 Dec 2026 01:46:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363e80sm39882566b.7.2026.12.15.01.46.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:46:58 -0800 (PST)
Message-ID: <b4d5a964-2f0a-4091-89bf-28b1b2287257@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:46:53 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 7/8] arm64: dts: qcom: Add initial support for MSM8952
To: muzafferkadir@mainlining.org, "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar
 <jassisinghbrar@gmail.com>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
 <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX2f7/qfYPGWF/
 P594zzSx6WMNTKAoObcQyjT/daSAg+WMXbOm/22OW0cNuT394dq/b2my5otbvsLjKuXitfQyjNo
 7Cvjmcy3xd4XZd+CpYLYRoB3jHB8cOI=
X-Proofpoint-GUID: QHbw85yNyDQcktb4QHurN3wcuG2Sgvkt
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b210c94 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=WdQf8cBVrmNyLlXc6-YA:9 a=QEXdDO2ut3YA:10
 a=TpgoBOgV9RAA:10 a=a_PwQJl-kcHnX1M80qC6:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX7QkRlGdkuPrH
 LQUoTSkHLIalwEuxFddLPikxGfpsP7Lbg3eJKwi9L47FM0+bY2vMTrKoW0luw2X90XN7Hsu0/Lk
 sonZKLphmbPHtu6bYIpY9Wio8yRvlw+TV651zSe83HUQmh1Y9Dr8VuZ2ThtKE+gDpRGbrm9n21L
 F9VR5C1jp7DfIQbbTpe9iaiZzb5izjKpZze7QTwHpQ1yDEooZCw9b/YAha2v7kwhds9Drsl3y2k
 WT4tdXoFDdVFsfhZJ6RSvNbnufJDjq592+RELagLCtunqD3dB5lsrjARdu5TLZiaiGqJnragKUE
 B10BjiJyOOQ6h9L+ill4ioSNaSsg1ayVPfhCbFEk3wwKcx9zD25eAQbSpwof0p1G/vshkaQSKZG
 SHdLjTQwffm69/n9siV1ZIhfY5n6RaUoyp75DnaCaEzz6UemI3u0X7kyqYD/Cd6uGXSw1bsUZKF
 dViftQ1N8lQHPqTG8kA==
X-Proofpoint-ORIG-GUID: QHbw85yNyDQcktb4QHurN3wcuG2Sgvkt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150038

On 12/1/26 8:43 PM, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add initial support for MSM8952 SoC.

With the other comments taken care of:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
