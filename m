Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251865;
	b=W2OPRLTwfPruO1dm7HO3R0fGvuCsTVw3MFn4lSwXWKH22Mf/SejtOUwtaxL4NZAXz3za
	 deTWFGvFnEFzJfW+5VwG3PD2CBXmWrh1Wv0gRpKxbXJUkZ98eYPiH0xN67BpfaLkOeDyq
	 iSuW1OCm96W5Ap/e762awQfPAkDMGmAPl6vtfRh1A6jQ/KYVxz2+jXfNd5I/1TJSuaYh/
	 kUrZLNTURc3TZS0CwXMipGzwucrM7PYj5dBUPh5vZiEx5PnH9aKFeLd5n/BQj5CkFhLK1
	 CXyMlhbXZhIr+GUj8WXts4HmJgJwYwV6cnxgcif+Ljagp038F7VepOs+N6CmGVA88JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251865;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4etYVgGBBMpOEp17aQjoM8kaqkqNiD8bXqdAWkdejbQ=;
	b=olCcjLjcMsMAX5et6EhSKpceQgEpt6TDF7IL1NeeQMeBZsjCpzS+HYJJcIYhZMVN5Pd6
	 aaTNCSO5SlEJNyCKbOlDMbNuiGzTMas2c1GhiCyROaY5HhCILBf4bIyIGaXQ8BRj4UHwg
	 0z/HUDTheHy+qjTIgXMINHLRWIHkIkr+FDvhMASvFdYhjyMxH1/nV8Op/a4ASf1ReNspP
	 BuRcqHwARlN+0zio9c/izt2PwBqszUlqmIAjjVI2TwZjHaJcCX/3JS1Lqg40CdId5AwUR
	 2bmgGbeboOMagkpK3EPh2PYbuDjwTUBY1gV8xugONUW9Smatd3sCL8+QhIGElkeRsTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LQ3QWJ1W;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QICJvMcr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97936606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97936606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LQ3QWJ1W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QICJvMcr
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHTFg633841
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:37:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=4etYVgGBBMpOEp17aQjoM8ka
	qkqNiD8bXqdAWkdejbQ=; b=LQ3QWJ1WjfUvRuU50eFwVG8yk3VIY3xJqAgj704c
	I56qIqGF0byCbecqOZz30aFGxEYyxtExB/+tC3Llm0ufTrYx1nj2RXzzK+eN77rk
	HS9VWmg6C2eZNMzAr0CKM1I5rCdLzDzNkxlvmEE5sg+WBT15SyYzAh2qGZ5vu1wF
	9xoQSH4lvRVP9UEJUCjrb4qXzOwE/UmZKsR+1RwRZmgYMYP6FyoChrh1ZfR904p4
	A9J1//GIFJaAY5vtntk/VX2IatveSRaShiyrlfwKo8buOvBBuD0B7Svl72PoW18y
	r4Um2lmzfTm7te6w3TOXFOpUNIPkIyRvbZLSELTqB6EuAg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsj6s8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:37:43 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d53d0bd3dso50798521cf.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251863; x=1797856663; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4etYVgGBBMpOEp17aQjoM8kaqkqNiD8bXqdAWkdejbQ=;
        b=QICJvMcrcVTyyPaOaIUXHR+0EbB6RNUD/hclhNDYKOOX9xI/oErZeu1KUC/pQqlDib
         +Jh8lTXZJLtMIW+x8ittb9izcE4s52Z6wO9s1fAb7zYdThEGA/nREutXp2J8bj3nl/0a
         8e5zhopKFn/qhk6wJcPYTiVdObZ2K9+qdJ/Nv2jMWjodYD3UaQ4XzR8TfhJvW/CRQtZJ
         PlHMi3M7LV3FbigyvFKLeqJjI4XFvTLgQ8fms0FnArZcPyp4u8a9HjiClHj2DJ1sVUaP
         64Hqmads9xHVJe1leZTVlDQTN8c+KVrwk075QDSpvH3/1Fgz+FBFOCsIk70EtfWhq1F5
         4/AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251863; x=1797856663;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4etYVgGBBMpOEp17aQjoM8kaqkqNiD8bXqdAWkdejbQ=;
        b=eDInI7xkiqQm0D+SSpea+FhFgrl01lFgo6ne+68VwOe0Ui+vrowpZ2TDKN7L24ZVEx
         FCK5ye4pRStps2bO4AEygrOxqdUvB2/y+dtlfC63Te1VkqRNRy9dkFaf8o+p56KkQjUX
         mNGiO/hHAAX0EN1W5tOnl6irqOAvxYAIWQg8TCA7U53s/Kt8L/aBYFHDnVzcD2AgglGV
         WhPDoiG6zVtudQynK0V/ayv3RnAjjWGqIjMAhAfviv31aeG0mIjwq6fZqkygEnWqbkM+
         Rv5j3l1WVfrgEvvMbVeWVt4IQ9bHJkswygVMXJCP2gdKb6HeqVLCzyJH7U0yIa20LKNy
         jp4w==
X-Forwarded-Encrypted: i=1; AL+hErHYNFo1ZijmV/6avAB2te/yMPKAiEQ35FK70aXkMch73FFoWfx12M+SqLvqF0eg+alcvXBVLT9/5/PY@vger.kernel.org
X-Gm-Message-State: APuU4Z96NiQFO3zf5jtxR1m/Cx6Dba59gTb30DbNVdM3Ef08bnJAAaBx
	JO9adUu6AZ/cpSHsKmugNVSXPzg1UqnmCKIvWPBHKLxU0B+ngZnpGJol5dFIo6TO7I4I4bLsuFQ
	28ZnUfOS/9awg+Vsywj0ck86jO/BEvS2yPkhimst+J4myyGHahCh088LD78827quF
X-Gm-Gg: AZFdTZeXjpnUOHDGwu4UaABMPk3tY5nbXxWrYzHOQ8ubjibCufhsjaMTCXwwasQ516t
	n6eSTuNPwTbpwvMMvQuFd+LsaKUb9ijqIRkiqqCy2R/flNJ64zNp/CQ5jRrj0/pjd1MmJhzxSW/
	NcKLp+cbfowCpKvZZLEzAIv3Y6bnlk7G1bJzS3TxdLAspusraHbtP+gne3KVYExJIUdshQLEemf
	mEM3t3WaKw3Gn9rJiNVaT7A32tdWN6A1GN6Ld2wdfbFRWDKRNHdfJSiUFuk5n7pdvDCaYJoKBB+
	PcwvsWGsV8bHSiSqzeWeurN/zxDqMFKGhJRSoPJ2mrNqxkPwDchc2Yy+/enkrh7qh7RklBl9MbL
	nABaHaHBuu1/FDa0uudI0ukE4MqeXpDCr+aoiD5n5itaZT0YQA3YyPqaGimS7jx0i3gzi/H97
X-Received: by 2002:a05:622a:5e0d:b0:55f:cf8d:7d42 with SMTP id d75a77b69052e-55fcf8d8936mr61626391cf.32.1797251862768;
        Mon, 14 Dec 2026 04:37:42 -0800 (PST)
X-Received: by 2002:a05:622a:5e0d:b0:55f:cf8d:7d42 with SMTP id d75a77b69052e-55fcf8d8936mr61625941cf.32.1797251862126;
        Mon, 14 Dec 2026 04:37:42 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd140esm1328985e87.49.2026.12.14.04.37.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:37:41 -0800 (PST)
Date: Mon, 14 Dec 2026 14:37:39 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 09/14] arm64: dts: qcom: milos: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <7nj6gpyegnlc753pfrljqldvu3ql3m6jwyoo3ftxdilgz2iak4@x4m5f3hz6xw2>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-10-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-10-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX5hTIKaOT5DEr
 xYGRgkCaLbDYNRF5tgCR5XWjMfJxzCO3CawJsBfo0Wp8s1yvYHRST75BddsMJk1wJqrlbut1anh
 rfrnADxbupy5EICPKKLksUbvrbcbGM0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXwvtoitWV3ul6
 W5B2j+CniNmtWn7EjgA/AMY7U6Isjpt55h1SjRBgW4MMz3kqSDMGoTGpANQVwtYTN2LKYbMBUF6
 36EyJXixf3vBWSc7nWAsclkzA222Wdln+Hk9D0E76AeMBU8MKW8QTvS0f6/HgQ3593fpJh+3bwC
 J4EZhfKKEkBJQuF9zTZhkw0fx4vRzSYNCMZzinhy9uYNbB3D9g2iXMZPWKL4s35PC6Nrcg2XBHa
 Y+VVwEK4a5TcX0BYXEW+B7zLkYuqmT/7mberL5VNHMXCo85LTLfg3epWqEZJkkeBgY/9Xzl0y1p
 kthuS4urWN+WcjOu40WHxofcm9K1Kdu26YIh8/6SXt2uPfV38y8ErPZtvIbMrOxuEWn0FfLJzQ1
 6cMxLippAS+ah9M/pvUZTuKLvqq9H5hoHw8YsfBKRqkR5DHy2wZCSCQrii7p2qnuF8NkChQfL1e
 YnxxEllBf6Ompi7UVrg==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fe317 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: AAPkg8IdTxc3Ambi7G9R_ZRMP5FGor9u
X-Proofpoint-GUID: AAPkg8IdTxc3Ambi7G9R_ZRMP5FGor9u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 26-12-13 15:54:36, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: a6a2c01db720 ("arm64: dts: qcom: milos: Add fastrpc nodes")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
