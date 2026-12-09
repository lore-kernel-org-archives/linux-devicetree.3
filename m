Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827480;
	b=KqZSZ/tbQWpuM1N6sUamN9FsN6xCrou9iCpJ/B6+iiHnihBglzLGZI+tNfCmK6IMVRGf
	 3rndEzuuBNbvyYTDMBHf/gmddcu0474TuDWPKqTvHQ7VV1F36ja2WbyErql/NeT+e2GNR
	 UxUL8a4wg56YtSS3tpYxYGSw8lt0PMOdmstVslG22sdfwIhYa7zCtD3SUXYmKW3DGEO8z
	 JX+8ZCCt0JVYncpmEC9jgVpLYiyYpK13bWZFK0DFh8KRX8cwfEfyxkmSBdyhjjjsvDBhh
	 ceyljFTDlL4I1d/rCupfZGV3wqyeCZId7lH1Tyd4zBDPAQkvUN68LvXudA4z7NKmJgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827480;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UkXAI1Yw6dquPnubPXE6DXDZv7mB30hBnqgS7bAcBA8=;
	b=xVZtl5VmTC3JTRWvOuUI8SpDpS/MjfZKOXJvElFPGJyE75hYQNAHHEf/VddorY3H8csc
	 R6X02z38RtXCU7n8gqEhx18zNIqocdBXYS9t5J794t9svRwsRE30tuzcbq4KPFOk77XRu
	 gm8TAfn6Mio9THzeeopvkzdGNCDn3qUzKpGdC94B3cE+z6TDFcDo41pZiHw5nyes1ovp9
	 QS7/gOOi4Ox5JrBcXtObWnyOFp4LTp6C4Yka6cWl+Uk46nk+R5sgT+HHX2H9kZudD3BL8
	 x8GWWNhrOPbNhVI/OFvHgsDhtkYmgyCqVjhUxquHm+Rw6DKhmJmPNuXGBC+gGBUa2ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvSiZ6G6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W4ZpjmP0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE33606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:44:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDE33606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvSiZ6G6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W4ZpjmP0
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEg0e1062773
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 14:44:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UkXAI1Yw6dquPnubPXE6DXDZv7mB30hBnqgS7bAcBA8=; b=BvSiZ6G6ATYVFqNn
	ZojoEeG1lTumEKoJH58klCcAv8HR3qYayzMQMzvPKrntfjbEw4V4s7gCJTbJXOM4
	szVvtPztO/Ka3/vmdjR+CD5XCnZsokTWaNxghjI4g+wffJMJ3vrxa+5Qvy3Iiy2e
	a3OR/y5Ug3rGcfEISEKdWfArLfTlWa2SMsmKvNBqyR+JgLoCDYkmWd6yi6AxfhQV
	hzbkIYPnboyPlmmXkg/Bk2++kELKTdXSK8U8s78WQOtJeT55nEJDwAx9Abea+svr
	C8xP9XwkAtPzSf1u0tRCwS/NwjANfE3cIK+D+JJLon8Eosa7rcugdhBgOzUQuGrx
	3IFdJw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqrx48-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:44:37 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-943fffbc5dbso21020585a.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827477; x=1797432277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UkXAI1Yw6dquPnubPXE6DXDZv7mB30hBnqgS7bAcBA8=;
        b=W4ZpjmP0L1/Wj+4o18QoaVlIZCxGbfxkNiGsbSuL+CR8Bze3qmm74dDlgLQDEPIoc5
         2SBNWlTh4f4ekZN7xR7bNpOl7EkooWgd3ZLsLJ9nXYfmxGmM/loEzulQHSLIqZQI2ZiB
         FFJUPpNcCOazhrg1jU1iVae7EC5faqMyVqjSpFQDeM8rVLc2vflkQ/w5Wzd13e3mR7sM
         2qQjNjNY2UudY8YUzvQbrK2DFfaP3bfMKX9y9Xjqfewx4tE6eoKLjOMCmZkBDfF7nPuR
         7JX/Hl8HWDDrr8ard9KX5rWL/EMbZQynRjw+gGK5sJMaLVBd7S+PLD1HsAy2cGeLq4wN
         zwqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827477; x=1797432277;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UkXAI1Yw6dquPnubPXE6DXDZv7mB30hBnqgS7bAcBA8=;
        b=BD/uwP576ImxS8TP9UUKIRcaU3Ab35QOn2YQJK3bpny66LeIfaSOOsuYOlUqvvsOrg
         8VQLMTAsncjVbztBAARwvb2OuqFJwk/jIuK+5Xj2ziXxX7RcHy9Q4X+9v/h82ARV1O/H
         mk9S38Y3Exh71G0zXh0nfRk8ABGUS+vOCmfxZXJoOstXGB5EfSiYTaZnLMaA7epkZ0LL
         ES4/5HnawqkLJGBdRWVvV2PJ5HxtR6JrkoHhUrUycs5MwA2s/9lm9rp0XNIgpjH6GEp4
         PdvmDXHWxMkErvIkCQZcY6fhDzetRbqx6rxq5ju91GvpwPQznfIb8CzhRtu9TMUx8s46
         Y5ew==
X-Forwarded-Encrypted: i=1; AL+hErHBqT7DyCT7NxnU8khuzQ74Uof+Mu9nVfKjgoLDvRUE6jesdhvuk9OkiGlkZIiEVz2Laz1DgmdZ5TeX@vger.kernel.org
X-Gm-Message-State: APuU4Z8ebWmRLEHSNu7U3K3dRQAbZibwALCkGb+pxyacjddiVHCZJ0dd
	yRUpbs7ukEQltPQW8Gv4atrvbrH1Nwglsnop0rOqLYpU2BkR82OWkSDWYknmwcCF5txYwHaZliL
	CHp+YcaGikJX0IWBLmwfFdXM/DBf/ZaEWZBbKfIywanWcR4MDuKBSy5XAx5rhS0ld
X-Gm-Gg: AZFdTZeHK8fKZaEIvtQepeoZ1aVi/i+rIaIQCMJM4xvAdysHd+lw6+CrZvsklYC87Mg
	aNSQcs9HxLrfpKE4PA/lklANC4s+MeMogekIfTtysUnbjhAOdakxdzSrwBu42giQQyFjc0BHVFW
	mXVxClERVQMiTNtEKVyYdDFizFVrlLnghcmGtykFzz4BhEB66JwJ8bvR9SQPdPy5TLonHwFODfM
	dfIh7teYdkSd75kFBoTCyUN4lLlYXUH835eK6Z+igX91WF99u6J16QqZ5zE4m4lQBa7uigKHt+T
	Z1RWCsh2f6MWiLMXWc+9ruWHhnGrp3YTSpOEJ+AmudWXBT7ngcXTXCu5Xf3rJikblgE/VUZlJP5
	fXKAza/tH/tmKwbrlgEQ8Dv8jJ9anfGyXR1SaiVmcdY+t1BogBKxI7/n4v5PBmSxS12oxCg==
X-Received: by 2002:a05:620a:730d:20b0:949:5a32:af48 with SMTP id af79cd13be357-94ac94500bdmr230251985a.3.1796827476920;
        Wed, 09 Dec 2026 06:44:36 -0800 (PST)
X-Received: by 2002:a05:620a:730d:20b0:949:5a32:af48 with SMTP id af79cd13be357-94ac94500bdmr230245885a.3.1796827476143;
        Wed, 09 Dec 2026 06:44:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66643cb3sm773621a12.19.2026.12.09.06.44.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:44:35 -0800 (PST)
Message-ID: <edcbefb2-37a6-44da-82ab-ee36052b13cb@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:44:33 +0100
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
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: sc8180x: add SLIMbus controller
 and BAM DMA nodes
To: robertijtsma@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-sound@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>
References: <20261207-sc8180x-audio-dts-v2-0-76fa3de4de5c@gmail.com>
 <20261207-sc8180x-audio-dts-v2-1-76fa3de4de5c@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-sc8180x-audio-dts-v2-1-76fa3de4de5c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b196955 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=gLx3dIOWAj1M_O_JJTwA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX8CaTEcvxZlcs
 T1nKZspDZGuwmGoAC6gmV3AOfVxiz3Yvmo728LJ+jbxEy3D/rfixRoPnFium9snzhJyIyEzL4IG
 QF+NvLQCODZOMa64Ii5rLM7mDon2a1w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX/Qwy/KpZJs77
 9p5DM14aykWhE4DgFjf7vM+u1SaTWK0D/KA7OxHWScVNX9qXgZ3sAH9Bd1kx3Gw+pLT/0/3tQI0
 4R6ETUORJGXv2dR3RBFfMhmbdh1P5d0UBoae7etU8vrWFU7lrjWU+fVo86wnAT5pGogNuPKblgJ
 NKRXjKw7Xf85ml6qoKmUCeNythZ9JsPD/s8QisDPXpso6Sjgqe4Y46J2P3Jc1mgQvj2EhwVKwKa
 A+STaheES14vFcqMyRncojdProIz5hK+f1CFkc3lU6zGDETAyuOL2IIgkaS58wzXBeibxGz0crG
 /dSNi8WRmO4Z3voiLdecvv2OF9DTskP+6HfpieI6Fh3KWDOoxW5MZS+t3mtTxMa/LLgrxNuigga
 S+84dMxKHrxqSEwdWX17sr5TrE/2yKO8ZeBoiW6ljh694mC37R4olzhZ2nMg70Hvt7aughazUvA
 mRA6L0Rn67Q3K0bnWMQ==
X-Proofpoint-ORIG-GUID: by3SYpSaBDIWcqy-nyGZdO2o5E5AoFBZ
X-Proofpoint-GUID: by3SYpSaBDIWcqy-nyGZdO2o5E5AoFBZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090055

On 12/7/26 2:18 PM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the LPASS SLIMbus NGD v2.1.0 controller (slim at 0x171c0000) and its
> companion remotely controlled BAM DMA controller (slimbam at 0x17184000)
> to sc8180x.dtsi, disabled by default for board-level opt-in.
> 
> The 23 BAM channels (0x2a000 MMIO window) and 4 execution environments
> match the SC8180X ADSP bam_sec_config pipe allocation (0x0003ffe7 for
> ADSP EE0 and 0x007c0018 for APSS EE1) and are required in DT because the
> LPASS BAM clock is managed remotely by the ADSP.
> 
> On SC8180X boards such as the Microsoft Surface Pro X, SLIMbus connects
> the WCD934x audio codec (and downstream SoundWire WSA881x speaker
> amplifiers) to the ADSP.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
