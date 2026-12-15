Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320654;
	b=MyWvA6EvvvPwSG40UQPzM9i0pAB2Kn4hgo+PLQurpU+BCl394WIy2TwxUoYoMOY/4h3l
	 EkybpvWTT/Ybjji/RV7hOFx2duR+oQngjSYqZPbmqfC8t1jMoc4IjqTyAn+DQwhcbFh6C
	 VSoyzcbHJt0Tsd2WDxtAZfKBtReh14z+/gJCr48W27AtaUTKJNka9W20W8EIPpleioRYC
	 ztBMxKbrObDTG9cB4s+chDTrEe4gfbK4kUDtA2vSp1hfxASg5WQWS8xZ1mggd1PoifI+L
	 0+hDZewnISCBrlx3R9qfbgFQ0hOOR6yvt5UD0A6oTs6dPJKaz9YDzHLGnBPjg6fQcEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320654;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5dWBMprUJjvE/E9egm7LtPkgYh7auiNGDfFgL7c5lnw=;
	b=AUkMlbU1kSTlv1Y/QVm4c4JDJ3UfYriiJAo/bVpR0sg9XFArewRW7In0UFT7XOmvSoLE
	 iUWYox2khvFE1mneV20CmKqlPJnAI74aW16USC/jvHrf6C/f2D8E9tEjTduLWnAZX8Yy7
	 qF+8ujKpB662zH4RVGleqA6JbKprH+BXaeZ0ocEh1FKXY+A2BclOkoaUm0s2df846Apzq
	 2iNdonjJJbW7Rwu7rFtj0apKUC7ufBzsy/qIz7k/Zf+cbwI3LdOZ4/mbduEyHGfI0RzMz
	 ysXnaaV7p+e81mU+AUqDNMBjq26RGFYLVuz4Ukb72YAJMlUfEHSZhAdFC0ofb+K6Oew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kvdGMrhv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EfmKR8hw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 052B5606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 052B5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kvdGMrhv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EfmKR8hw
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GH1F2932530
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:44:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5dWBMprUJjvE/E9egm7LtPkgYh7auiNGDfFgL7c5lnw=; b=kvdGMrhvKWWoqd8O
	Ui2Wd1y9kTeDrSVMysbKBhoJUia8j0T0TixY71Zv2UsYTKEPybS8TuMQP7M+jlfs
	ASW/C9Pa1zAsbMJKErqSvq30ZytcFRfO0Yf2BfkLIRMtc4dwC5gHPZabsrfLcEEe
	TYlohu3o+BLxiIqU8AObZiSAe2OjCmFD+X0gM3GSjTBFw46FPARMYhNhLOFlTi+V
	aOrnaOBJZzK4HYcYSqSp36XbR8MpRyNhQXi503sjRtO5cqs+g9lvxmP18JVEmcGc
	hvkHfy17j+UiOnY/9BvzHe4uBB1RfdbWaMw6hyTCwXgd4jUAG6UoBnSP5i4NGS/R
	Z+vORw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd50vvg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:44:12 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f053f95aadso6301805ad.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 23:44:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320652; x=1797925452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5dWBMprUJjvE/E9egm7LtPkgYh7auiNGDfFgL7c5lnw=;
        b=EfmKR8hwWEEyKHRxUizOHj/NXbhtniCLACda2xsiA36k9tI1zRRKP8Fu+Nn04UI0CY
         M6ceoSdQ/a2dp1oxQC5yNTuJW7qhLvZvF/lUyFyI21HP4Q5fns7wjlCcruMhkN5J090k
         2yaP0hq25Xw3F0UV/H1KOsT3GxbfSU8PhlEv9mrZlHr9ponOwcKjrY9d0f9ZC4+SmhKR
         jNC7x7tfUEvdaVZ7Bqv9KSwlJNVChf+kyRXRLddM5eTO3wElw0YrRcbXQgAYL737wYZe
         hQ9PowGwUZmz7j/9m7HcpiQGE+RUoyBiVIh//xqMmhyiEx4ElZPM8YE5lgU6fLvYDsKA
         YEMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320652; x=1797925452;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5dWBMprUJjvE/E9egm7LtPkgYh7auiNGDfFgL7c5lnw=;
        b=fPVL0jcqekOjCwzQVvCEM7s7LgBjGEkNQmmx6up3Ba3PuSsLbJCOeaWWb4RGBfqqiH
         5bfuYUguUHABdhkg2L1bgbMgVoKlHls/6WakPNN8QXhA1OnB/yJNNqps1snD7IRwJEug
         VKwxxxnghMKxJsDhTlHNW0NUUzTPaJYAGwdjrFIE4VC/RBN6icU3d6BN737zVTR5hNcf
         AllEtxMEr5da+4Ls0VXp3EZBpydUDlPQ5ECoC6dx151Np6J7kM3vUB25OlsqePXdv8LZ
         HWxFMsN1VOTelHAKq8MYNtStaLfA3Ay8eaeQXTvGPKc5LmrqZvDVvbM+NwJxwz7vskPO
         X8Nw==
X-Forwarded-Encrypted: i=1; AL+hErEx26+Vf7g+ucDJAMqWn9ucBsUHs/Nj3Qd0jKUpmmne03LGYdskzdMzy7IApC6FHd/cLQGnG9FlR1+T@vger.kernel.org
X-Gm-Message-State: AB4q+uFhMK5sj204+CfLa9Fe62lwphGenhwY+D5bYTZnIAuo3TtppdK9
	mKZQEZnlYA2lw/9Cep5v5NS0ZT65iu2aT6giOWKBoRN4B5qBqKBU54dWg8Ryv2xwW3xfFZGbE8e
	HEAakM4FOvwV7ZF+SgLCjwTBVAvEll0Uwjh/6myIG4Y39mQMXmNw35GuBr1rQ1RuFBR1PVQfL
X-Gm-Gg: AZFdTZcdtY9qM4za9JeE0kYI295axEV3Ib7vZO+/kPpNIJhyv8cjP8S8HBuQbi8mEdI
	g96+TEnH17WjKgbEbpvtUatH8917y/j10V8fdXOMDTSlf5SbtEukPeyyaY6aeOdXVmLA+YTPUO6
	y4eSbXm+NNOpcvHmf8ZkMZSfytcjK9+M0XW/Uj70dVRRe9iDxi4zhhQamccolGX1ntsN7BTd2fS
	RrZYtQ0dvOtS/PAjSg6L1ZStfji3Sa+nLbcHxeT1JMw+L1JmG6nWd/Z1KGa1EB37TZoLQguQPwX
	sH7Xyf9B74pMZrdh7quRJpIX+LcI6tvA2fblDJUJvLB45FtNZh9NJRE2AcAbUC+VJAS8+2+pKDk
	33z+TbhWNayqWB9Ic9C7ZOl7F/WYo5teHh/VesPKXDTxAyU2iMflSxelE4syzVk8XnM4oacBa8l
	kIxipvb1YbsSnR
X-Received: by 2002:a17:903:388d:b0:2ef:ed25:514a with SMTP id d9443c01a7336-2f5047b693emr11455825ad.44.1797320651929;
        Mon, 14 Dec 2026 23:44:11 -0800 (PST)
X-Received: by 2002:a17:903:388d:b0:2ef:ed25:514a with SMTP id d9443c01a7336-2f5047b693emr11455555ad.44.1797320651277;
        Mon, 14 Dec 2026 23:44:11 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563a5sm11533885ad.28.2026.12.14.23.44.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:44:10 -0800 (PST)
Message-ID: <079a65e5-8c1e-40bc-89e5-fd104ffbb871@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:14:06 +0530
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
Subject: Re: [PATCH 03/14] arm64: dts: qcom: eliza: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-4-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-4-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b20efcc cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX1BUXuudaO9gr
 FWbK8vXe4AhqMhQrl1o8s7ohSuwad6oE1zHTcrPwF7RvtjGz+85TsiRQ6Af3sz/Ps6WztMhx5uW
 IF3o36wjCOjNefAeiJcQ7OqopcdMfrGDAJyhTVc8oP0Gg2Zaynr5P9hH3CizvKRswE/3+OlJtcp
 E4OLGvRtn4pBfvj06OxdXlmjLSsAVkE3nm8t2lrBewvZdjmJWe8YwTDh7J/B0vPV0oTrfMu9XGZ
 oli7nxWrfn7JLjlPcRFMCm7aWpecTEpPYKjIP22Lxgeq+uG2+B5Qa/n3Ywt6Psz+hJhpyCisO+2
 nfSuN9U71NVB6EGpYx8T7Mp4+cTz9vupmP4XKAZLd0Rf6bqw+wCh5Fw0bEtv4andjb0gj6embRf
 PipJkPlOyKST2pR0/eWQCDbrttXE2rZ1maQO6gx7SyWw8CKTJ8YLF7nasCxfv3HSOLJyfKCZ4ri
 UTOxBezWJq4QZ+1xuNQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX4YHNz3RVHSoe
 JM7voT52VEJDBDTdmJufOVqFCGvmk5mTv9ENdxOfapIFemV/6wLKSi0s2HAgIpPbXki0qNn02Ms
 cxV85+u1mo6w+COagS3HSsCSuRnDIQE=
X-Proofpoint-ORIG-GUID: 8FYsouIPhO4cSRvNDvWqzr2cGLJduwG9
X-Proofpoint-GUID: 8FYsouIPhO4cSRvNDvWqzr2cGLJduwG9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: 12d7f2067e9b ("arm64: dts: qcom: eliza: Add FastRPC support")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
