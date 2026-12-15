Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327520;
	b=BYKuU+faReNVqPQ7LE+kprV2VMRt2BVn7PFMeWltNlT8cicgcUZmNvQrnWT2IpEyiVjc
	 4EJ5b5V3Nbwm7ddSZE8dyFOtpuezk605GRUKbDgkjvWuRT6pease1ylyolslidEybTP+2
	 6LpNk7deRlgPCL8Gfaj3ccZkJCA++G4RWpFrkZrXwkvwQLNJpIOjbKBHlO53uDWiV3L1V
	 UwVUKE/tzrjGlJd7621CyMybAtpj8bX4Cma6c16WoL2V3wgloJrjC6gBtV7BZwnmoqOM5
	 EraamA6Yk5GiwLugeRPsmGTY8OoDP+nlfJR6sHl3OK7FfKnaBGevYqbJ0HKCGU/EC9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327520;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XQw6BWvS9xnRDv8ajED8/AdZ8QXUAzIxbhG0Y7LhmW8=;
	b=kAL4OOMrG90ewlx5Ta3j7roVErq3/1GOLD3HZGCI6HsIOeOL1FcO5LT+sGcaS6NqmJNi
	 UYO61hQ8ob2HBhEt1uwUjN9i/2TKroEbC1KKmROpyRTNgRIQfoOYpio42UCJ3Ks4W0KOb
	 0baMBjOycgUjY7zv1EVIqAmG5XkN8Yebxm+qBbQYLxd6wGi5MUtWfV8WZdAijKEQBvIZU
	 a2A9kyo02t6KPA6C0ESJtJ35YHn6bSKJq3tCHn5mhdBOBLTLvusFw262qTanGjBQYgsIX
	 wf4lXW/ZErdTald3BU+zN5Stkg6zAse+vytc174GxEDfsricwypkiRRbK1IAgRzZ09Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mGCriuln;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BzNjFxpJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E74606A32E
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4E74606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mGCriuln;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BzNjFxpJ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4twFW1465479
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:38:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XQw6BWvS9xnRDv8ajED8/AdZ8QXUAzIxbhG0Y7LhmW8=; b=mGCriuln9DEs2p2s
	9nhnSBdTYcLBqQib/BwnBo628Mn3sm5TIKKtzk69RS1D5kgQw8aigkQYflyIQdRR
	Wgwl76AjgHL1NdABgBb+IYP2YXUS5D4Ag0GQm6S4yiMfjzV9UkCKqcnkdEwdoWSB
	IYX7wTJ/CHwUwkzX6twEeqDsh9TEOljqzyJpDjmZbgUL60TeE1MpYYIhc1UN1bAs
	Z9RL0dv5NxM91HeYe9FB3gqiB7iL8yY2XGaf6TJab8ct3eYTyhKH4gRkZ1+q3QSK
	F9NNuAjjGRw8rOhQRuBttGdDL7FDc6s6YZ3nyrZyaKuJEWQF4v1s0p0OfNamqUfc
	upc/kw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy413bj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:38:38 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ece5baa1eso598391cf.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 01:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797327518; x=1797932318; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XQw6BWvS9xnRDv8ajED8/AdZ8QXUAzIxbhG0Y7LhmW8=;
        b=BzNjFxpJ/cWz2Zp3GQVOydRa91jKZZLlKXZe3b7oBFok95d6xVecmkH2GwBgMkEKPA
         gnekfy18qz6JaIBqzBeZv82SRaLA/QqPZqsWYOXC0xNkHGNAqOc4E0E+sCymXySmwS+I
         lPbwVSPbcIaEMHJ9QANMUtiy6MeRcWN4m57vXBfFp94s6o++V0DKs/6Ux/mRDJvR3JNK
         aqCksWRIXoLVBv3Ieo61GUXuOozCWabZZqk5J8D3l4LWjttj+prFqwYtt416ky1pP4/3
         l9yenQxyaZWEHOd/GSqkZp4vOywgijhY5diEzNPgmVE8VD8rb0a73Bf4CXwj2oRf9SpR
         2X6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327518; x=1797932318;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XQw6BWvS9xnRDv8ajED8/AdZ8QXUAzIxbhG0Y7LhmW8=;
        b=YPidbbM5/4f3YG/k85txm/enQXy1MpO81F9owkt+bPFtDxr2Z+x5RS/lE6Be5aAjIX
         ToT9O3KS5+rTz282f2aqzhx/RQ3Y9y1OFY3jF84Ugk64Wzo1HB1sZOj2xIL+YhwoGYLt
         KLxut7d8gxrDSQiTvGHZa2wGRcT09MvnOvRHpNemoNhdV+z+JyMSshetT2UsDAa6DZ9z
         /2fmqzadFRahn3ZEhOQ0qMJ/T2vJwNcE1Jk0z+qpFfQnN9HCELsqUCaXFE/jIIZv0XwG
         LDKinFmFXbvkZCDQem5pPh/1K8yJIVYBEzmLj0avk7auTZ/pACsrvMISxbVpJ0gQH1xW
         EgjQ==
X-Forwarded-Encrypted: i=1; AL+hErFJSS2RbAQv6FGC2r26qU46TxDXdIa7wCkmduKu/bQnyG4P2Vdvvk1vGykSAb2c5kJsfI6TnRhS3NCe@vger.kernel.org
X-Gm-Message-State: APuU4Z8HhT4whM+pQ5hItqcUkN6pJn/hNGowRwqiggvOi/8Zbc/PcJhP
	6TyO/PEp5GsnV2LGv7PwsUzHDBcnPLQUfLaQ4nyBAqE4eBku+I67Ewp6KtjwcxXh/jHqLRC+T2E
	r1egRGObK4/UzMGxiazjeFigtxUf5jxnYrRm7hQ4AuV1FprDCBx9Bi/e7tz0IpS//
X-Gm-Gg: AZFdTZfsn0Crv8SDaH2FVQYq14vBg/bC7TT6T1rzEpKP9LJtoZ3UGC15eMTQNOYZVzX
	zXYFSXBzbE1uf7D9YOHxoTk7PzNFGeIG+LabfSkJxzuyb4+/TnmTSYMOhwas8qDmVOo2GX/bonB
	LNuPeu+4xMpT7YhBLxzYl2rbSFCWmJ18ZRh2JImnXAK5cGVH2yLqdwsR++ZD5614Cd+G9JhFGVw
	k5T1iaFeiUQ9MVZyvnthepjWs6M7zAQ02UGfKkC+AFOwqlAQXbCsLLOXrop24J9jl3jtqpWpcu0
	VSJe1kKxfxeN2x423vOb3dlts+GK5fCJ3Sm4sfuYxBPoP+8d1+MsFnfkcd2bVnJEmCbCehSCdwI
	mNlqlYHEa9npuBd8faLiLTGa9NXuc5VJI+oHovJob+qLxLbOkadKmch7WD6SOqIVPEainYVg=
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr226026081cf.4.1797327517868;
        Tue, 15 Dec 2026 01:38:37 -0800 (PST)
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr226025701cf.4.1797327517307;
        Tue, 15 Dec 2026 01:38:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d47a6sm36852866b.71.2026.12.15.01.38.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:38:36 -0800 (PST)
Message-ID: <83bbb216-8ce4-42d7-a700-e334f2931c8e@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:38:34 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: msm8937: add interconnect nodes and
 wire MDP5 bandwidth
To: devopenm@proton.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261214-msm8937-interconnect-v1-1-dddef293b601@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-msm8937-interconnect-v1-1-dddef293b601@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b210a9e cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=exyHsXJM-7AUxxgE9fIA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: leAWYIxXZNYxUjsuID2lSLSqO5zP0oA1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX8+ILwCeRjtay
 YtCI3prWd7xJBGbWhjsvmHmdox4puN6U+Zd2WCghGezDDHC03eiLTuTy1Vupl4MckaMde5BaAI2
 iqaCsf/atfoZNzqtZ+KW+F1lXlQ59H5vSDXw5S4q68pPa9ZaTIMxc1bJ+dIZED6uAi6EKFqp30d
 M1f1MfOaHLTrXwXyrimcWgbxehLDwgO1SW3LVuge8tj4P6z3x9HuMGsZ9C+nLpAu/PVEo0ucQkl
 gnaj7aAkUuXvRxytyGYGFyrO2hyAvVJ2UJY925+s3rx6sQimReSVwdBIjatus5WEP8FgxEc+Ykv
 qbqjt6kcfK5D1qatdVkGD1/SkCMbGe9KBS0dOJI9dFIbd6eET5wNYC2nkcdx6Il9/FxMGeYOO8f
 udAm7myIVX2FKWg4HEB6ZMCap/YqbD6QCWLnhWniR97Kd9OEHxyJq7pxGtQg6paCtbLfI8pyo1u
 0c6OaiNXB2apLuXUr/A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX1XMl80jjNweV
 Bmrk+nqH/aTlPGGsx3CatyhlN8X6Fwktf418tBmaf6W51ScT8xu4bbAXkz3FrNVvvDRLWTVa4Y8
 rBr6Skm0PpTF/QuzOsTrXXHGX8LxvX0=
X-Proofpoint-GUID: leAWYIxXZNYxUjsuID2lSLSqO5zP0oA1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150038

On 12/14/26 6:33 PM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> Add the MSM8937 BIMC, PCNOC, and SNOC (including snoc_mm) interconnect
> provider nodes and wire the MDP5 display controller mdp0-mem
> interconnect path so display bandwidth voting can scale BIMC/SNOC.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---

You need to wire up all consumers that you can at once, as
.sync_state will quiesce what Linux can't see

Konrad
