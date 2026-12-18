Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582570;
	b=Kj46M5TheikYV+/wHo/s5eV5iKKgcw4S6YEua/dmEtgKvGgql7gk5Mz15VV1D/eC6TV+
	 wUJsBgh3/xR6vnO0w93Y7KtHy8jePSoSjL+Hex7GoghAb1QY1AVfg82DozEkXHZPrjx33
	 bIy4H26/D3spDyWj7HruW6cpxgHg2jq7Ggncne45oKaqaihpiKoueOh0PDPK3HxcZEx8V
	 TK64cd6mMkPuhQtJvefMs2y/wmOEzt7urde7fGUPm4CsZ6Yup92JJ88jhhQz/BwM58Ytc
	 b47SsvsG+c/wSk3CpmdxgO+JuygDhVFS9wnBLir9EWl02XYL38XyjRpNic/TTAY7iFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582570;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6sKC3o5YN0n7LokdpqX+PmgkKHDlA/EVfMCDAySO32Y=;
	b=d4uLC8jYh7A/6sE7g6S68MjEFrUH62EuzYzXVI7YQ3wMSFL1s/i1j/bOp7AFeRx14bnJ
	 XxmJyj4KksDxf+qKUDRU2auvL8XXGz4JaLyFxTB/G55As2cIpgoFl2m2Crgej/milq+9T
	 YOwnsf5nLvO+5fZ5ksOEOVR/CKH+vw9/hAOBjAzezbirVuyUlVvtBHfpHfVH+GtCyYQpw
	 2lNzUbFOAiP5nw9rG0x2ceWKB/rROe/lLPDZ+GD7qsSv2ivpLDHC+yNrUqHf8ONUVrMAY
	 440bvnWiPg8Fwf90fkswTTjn4eaxolga90dIV+KtLs6NBj7zudWGFgLtDw0SOZSVoKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mjKC7cPL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Pk46/Cv3";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BA0D606A686
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BA0D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mjKC7cPL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pk46/Cv3
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QE4j3126378
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:29:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=6sKC3o5YN0n7LokdpqX+Pmgk
	KHDlA/EVfMCDAySO32Y=; b=mjKC7cPLm+6jQy129Ewf+9beiRbzmN2qM4l4wQGC
	T4wVTVRi/2rdj51aNam096dy9O60IJ0YiYjyPnHtxRzmP87aW2qHkppvEmoO/Rb/
	68fQxiV/mVY8zYbfvxKr5kbiJDQ6G1ZYp+eLZQ9BDch7iberpbzUny8WlqV6QaUz
	Y7NXG1ZUkPBRw4kQA0ZKHjFiVoI1k1WzSxnXo2iI6V5M9Ade+KWT2sRryYZ4FWOt
	KpLGvLyFUpfEamW0+y+vY3+zm18WijE1hEPiVIu0Zly+r4t/w2cj8whOdd27Fhcp
	GC/eNVNpPBqoZ2AfoJ36evnPATy1PfCJgwxf7t537WhWpA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea8fx4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:29:27 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f26dd2165so542503485a.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 00:29:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582566; x=1798187366; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6sKC3o5YN0n7LokdpqX+PmgkKHDlA/EVfMCDAySO32Y=;
        b=Pk46/Cv3DtVxKYDBWMqVnGmRW3+MsAaJ7crZrXXCiC9n4bf9GdCKzkxio70iOdftrR
         8LLlekiQXseoBET4L62AmDg8FppD4npYoXBmWaN6ddUv58NEanPE0DKSkcJndP/slo1a
         bXDyl+3/kmVRhOTxmRKBbhwI/+TH9AbFIJ7nMg2nTh6rhw1nh9dZ1rkIX1qf8h/aCKHz
         +nHJc9brEOhRB6zUaCw1pt3YwsadfNE58FRkurq+BugBmunIHG0FkVF3uqBfn0E4tUBb
         Vqk0Q8qyOSnX8djFpEKuvLVvR0HC9oDUQdSO5diPd/hZJB6L83qFghuTWvbq+u0+t8fa
         LYiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582566; x=1798187366;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6sKC3o5YN0n7LokdpqX+PmgkKHDlA/EVfMCDAySO32Y=;
        b=fCSoZtcIfUFuiRWAD66XzFtBh64cp0gMK9Ub6NV8A2rcoggQZLiWBGNjfiW+7OSxjW
         mXqrgEY0c51+rxSWmN0VoBZnkiiPwrz9zVRriiyOVgwC7AfDFdg6M5ybD3I4q9/PCOwr
         E0vMk0ihvXT73Hq4TF4axCv41JxtYdy6xMSRTADW48VGvlqAvHdOiadDBN0Uqf5dEQFm
         p1mBHlM9/IjM2sIQDbFBWPn2l27BbrjjTkYJoryLN3LJJklKWYd3mYDv7M3VxEQm+P2p
         9CY+sp2k6BZdiMGbq11XQoGv6GFQB9lnM6IqJsHqevXFcA4POQxAGb3eIizv+6VhOKnn
         G9Ww==
X-Forwarded-Encrypted: i=1; AL+hErFYyQcgDweN8qkSuy+BWAGh5VrlnoSmL+Rg0WAufXWUfKTYrerZUWXGL8UFgSi2E83TQnDXCsXf4+hK@vger.kernel.org
X-Gm-Message-State: AB4q+uGu9JWkk1z+dVNKgrxLVWj2zX9ATqMorH0xxc6GjB9O/kdEC+NM
	xDuSiwGjM4aTbz9zFdGN6+Q9WHmw3fVoN9Fx0jc7Ieq/RiY43B+NiHLTXYClcWWQNYzvEWFDEnK
	YBHDKAn81hQqTsd3M/GPsIW2D2dzUzF2BIKErRnVu8hDxcMPXz3Ue1/Z+FPZL5EAW
X-Gm-Gg: AZFdTZfhM2PpR/8oZ7zHtCyXhZZNJ1rNOmiTzNyPsbfois5Z1QeN4ysDJkpWRzBGpX4
	Cq1UGtzTwYpVvrudDLnN23S0LsQS4qd9zQ264dIEzmS5MM62lq0Qk8jLSmXDTLpkMk9xfhjp3ap
	LDEMznWeNhk77ntcTcksrOGvkbv5Akyl+S6UY7ATbpKv2zdxbem7UXy5RopgQMLcxvLMCgxoKUT
	iE17EFhsyRyhEpEdnnL5ZBxhD0TX5hA8YIFOm7noKJun266Y+SzOB1TsmBT7z8F54pvS0IJ8+46
	pwImOMzWk72kiOkhm+W64AShPqC4X33Ekd0otZ8ICJTZubJBsXZEwnu4YLpl4SoyTWtgUYLoKrQ
	aSNtMIRfkt8q/UhCaP1xvEbbWRLHLe9pd2aiYkcWL0eQSNtxVw5pMkiHT0CLSznyG4FZ80e6WYi
	M=
X-Received: by 2002:a05:620a:4495:b0:94a:8bf:19b2 with SMTP id af79cd13be357-94f124d7b25mr929325285a.31.1797582565529;
        Fri, 18 Dec 2026 00:29:25 -0800 (PST)
X-Received: by 2002:a05:620a:4495:b0:94a:8bf:19b2 with SMTP id af79cd13be357-94f124d7b25mr929320285a.31.1797582564896;
        Fri, 18 Dec 2026 00:29:24 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm18322050f8f.33.2026.12.18.00.29.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:29:24 -0800 (PST)
Date: Fri, 18 Dec 2026 10:29:22 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
Subject: Re: [PATCH v2 2/5] arm64: dts: qcom: sdm845: Describe the SLPI
 fastrpc compute banks
Message-ID: <5bdvvpzuydclpre7uc3tz7cxygsbpwqpdrxlhtgusdlodvuaxd@u5fwp3pzxevu>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-2-f1c3ef227739@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-sdm845-slpi-v2-2-f1c3ef227739@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXxsUUvWzPxNx7
 TQaFHdTSLAACxXnVHy+INFfDK8HTMW9rd7Gtag6GbcxHwju/q0FhOd1ZPjh6LfXhRzQIdpKeL0P
 /mi6NxBTXNlvNc79X9p1aKfj81hMROuZdL7JagK2NEDiR0Moo5Oz6p5+qt3qKDbWykgwlBusT2L
 wF2pP2sOvmEpuc5Ky/Lunb4+2lJ4+Qdg8ICeZwNo3NOyMLuftxgUHODd0aikerWMqt+Rr4+L3pG
 536tGywHl77c+a+A1uoBZBTBXWrAnjHYP+ubVPDbPU6DEuJlnFA6zB3G1HYwUo+vAptZl66GVv3
 IJQz4JB2Gr4NqrdycwM3/hdIyhRP2xd7Wb2qBtB/OWNtaYx7Z3XBSEMJUDhernKmb6JfrnejLQZ
 0bVNlpUrL0ZYdrHIXyIaRUpeLK9OS/SEZ/1XtYddbWwgjtwc5qP7g4+1UGRxQLhlDDI4r6l3Z1p
 KQXoBO4rCACvXcJYzcw==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b24eee7 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=iBGRMNwyvt7ilxkz2F0A:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: xkUhNWOf11O2jUjrlifo63xokUlTA6bg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX5BVW5cmMNREu
 ij/XwsrXwRiMLLSgWpyRmffR6tohK00+kXzKvLXEC70LL16+YEhsKEpuC04exan8qek2tQ2wnGu
 LpSOi42ia7ozhPnH3kjpy0EDpjBJfzs=
X-Proofpoint-GUID: xkUhNWOf11O2jUjrlifo63xokUlTA6bg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180033

On 26-12-17 21:45:30, Dmitry Baryshkov wrote:
> The SLPI fastrpc node has a single compute bank with session ID 0 and
> no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
> That stream is owned by the hypervisor and only reaches memory assigned
> to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
> fault that resets the SoC.
> 
> The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
> IDs 1-3, the same layout as later SoCs. Describe them instead.
> 
> The fastrpc driver uses the reserved pool only for session 0, so drop
> it together with the VMIDs it was shared with, instead of handing 16 MiB
> to the remote VMs for nothing.
> 
> This depends on the SMMU driver offsetting the SLPI stream IOVAs.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
