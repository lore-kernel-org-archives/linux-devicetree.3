Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032292;
	b=alVnasQvwgbhltRQorq1V2LDpCiC1WJUyAgN/1xbliofJJ8hXoeiPMBi06QCQ/ZIaNw4
	 drWIN+7K3U8TkVdSvZT2SNvohD8FnAXMHsMGvz7btvZyCJY2hp9liKPF4uTNUXDjYwqxd
	 sWZQLOOKP0jZKgCTHGMd8y5zXp/lgjewAYoQT3LKL7umntfOVA8sLzuLiWrLppVvdTLJs
	 09vEneOg4FDqlz0BkuxsXj//0Afle8ZrQt9PejHIQoari2T6wSNDNV/9GAhWA4PsYLOgw
	 5kckk4ea0HX59l9Znac0SoKqgyUiH5JchGr9nOOJAtFxrEzOMB/YZNy1JmXAVdiJShA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032292;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QrKa6FRAOSjaXlpN6TZaB2sDbWmDLec/kFs6M7rjdbQ=;
	b=XrHRRw17v2nE+i5zKcfoCw04PmfgxF9BVvGvloop7aD/Qx5jhtrClfiOy2jCidZJYYiB
	 sMJ++4Ko81pAz38XJ1+VLWUsWqw7/aucwmTmjUfukuNDpouGp5hPjGtAPG3ewOCyrfvKm
	 PaQF8G8sKzzKe1n1GhgXvAFBCj/rLX1BLmeOb2qJ4KmRKfYOqtiSWrZLyY0lyxJWl+uDK
	 qZX/1x5iKpZCSoCZRFqsuRKKZfOERvHP4QwVWvbwJOaeKNdHVLH8kTJFOq/Vle3hxdMew
	 ifedjPuOG2EcZu/E4SwzeRDVLEWmDWimVxi4k2kOKGlHrIb5pbWTDU3M/GyJz7A6C8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kTlXfqAD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hrX6z/Hx";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED4C606A6AA
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ED4C606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kTlXfqAD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hrX6z/Hx
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Xf8f3935104
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:51:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QrKa6FRAOSjaXlpN6TZaB2sDbWmDLec/kFs6M7rjdbQ=; b=kTlXfqADwrSy422J
	Nj8xDugsIBXkkC6LIAiVqm4hqK61cbiDrF6Vhr0A0LR3d+oqOQOZFTC2JxhpZDzX
	IKFcjCfs46EXUNPjz/OoW0MyLgcVeJ4u8CQpqTWz0jMRsARaSK625pH+5FTROK+F
	JV5cCO3/zLqHdMfvvhh8sdO/xrzlSf+j/ouXP1u8oEBSjBpyF2cgOyOUVf1TgDVV
	d9p2Irt+6PlzMAHhYeL3r5OUCdvd8aLEACkvRY0KcbzL2zzGs3v2XJ5Q75UDK9BS
	JGVa+i2wJ1XZukVRPIJF4LAnmwLMAbIPLm9f3AhXolzdCrmwAYNNPbhJoz4mm43S
	mWN83g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyj6f2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:51:30 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso23361231cf.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032290; x=1796637090; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QrKa6FRAOSjaXlpN6TZaB2sDbWmDLec/kFs6M7rjdbQ=;
        b=hrX6z/HxGk3OHChEPgQWd7Mhzt6iPHH6PFNlEBKDZjNYajHfTlsfAAhiVsBurprhWy
         djYPAkdwv/TPIlls+FwwIKXnhi6I7MCEMrWH2DLPAvsLWJL8dV/QjdRy5473HSFKmD4Y
         CIGl8ZoVVGTN8xsrhnWIyTTUt8Cvie2Ae74UwzEl8QrmRxwxgddnh+x+fo6zgWgFAEvP
         o/vCQewqfROndqWo2kl4FBld3jC1YpZ/XyTIgSK2DghL6nO/gc4OPJov9tjaGeWMQSJk
         BoKiByNKp7n0jd2V3AFHwmZdi8L+Tu5+PKlv3CdyhKSQi00tUi61YmSsV2EPWUaMpw3F
         VpEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032290; x=1796637090;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QrKa6FRAOSjaXlpN6TZaB2sDbWmDLec/kFs6M7rjdbQ=;
        b=w2aI0G7StrXOtAj1rIWwsrrixSSUmj5b+OUm6VsfFt3ODlV/jBGEDeG/R1XPtE/QK2
         t36PwNLFhr7VYOwSf13u4xzOm561NS4X5ESZpfzN+1XB3I0B+M1yt7joikwu0x/D9Ca0
         669MoQONARVqe4lBN00bi/k+e0Vh7TVEumm3MoK/6atB62GqKiiOc2iZs0UpScL1LOQb
         MQVTWWBxu27p/k/3buV9R9BI0Vx9NFS3b/uw6YkyTY5Cz3VW0Mx9pfvrPVoahP2Az5U9
         AgDYHGIy7wTJKY/Ai959TBjs3+oFPxkk93iHWaEhfxyhAttqk/7popu3U+uGtl4C1Pwe
         zihA==
X-Forwarded-Encrypted: i=1; AL+hErHx/TTYFQS9wECoIFJZECdxZFGhNi/FJGZ55bDnFDMkelhU688yN1A/4jxIZBp6rljZFfFAu7x7+3YD@vger.kernel.org
X-Gm-Message-State: APuU4Z9txZBvLAR7Iep095kQ6YqMmEFP4whNufYIHmaUZ1YvUZUSrjH2
	S4pmLHbKCyBPPb1JgwQZIIpAeklKOMpYxhx7LE2UAV2DnNI1d2lJVrGDHs6YNpcTk8/CmxY201G
	cTFhs53QplTFgwfyTOAtNyLfoN+5/o/Wblh61BaJU2gKX1XoWv/+8VJ3ujY5r4fVL
X-Gm-Gg: AZFdTZe5rXIPcR5JugTyVwcq1nTolNFyL51rG0TQ/JlS+SJ78cDHzSwRvrvmtXGXF4W
	4CClf82O5uxcaGQ90cc/s+nWcZxalbUkeUFo7NfAMl9JBUs6eKPdhcISYRUdzcuq5Bbfru9BMep
	uwj8WEYpy4SK/qtWIByLnrpzCCVTtYyqzIm/BJ751fFSEvjzsxAp9xgtT/6lNoDHJVZ1ZUkqGTI
	zeYvMJlTLBaMzXPx3CyArx/J7eNcbHAlzYTVam6NK0yUm1t2WQZP8TPjHHmWlYOGszJWWCnwmKS
	RM474363IWlwLLvIWfjOz64Xqp9tMxFXAfceryNW3IIOFxrdvJfFEp5J6dpNk+vo4U5Elkb+E9V
	K3mLy7GCC/S7NTfEQBahe1PuMruDeeN/W+ZkkBFHrO99Exfa0cdGJuHUR5OWzZHS2aAJ4hMQ=
X-Received: by 2002:a05:622a:e404:20b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55d768e4598mr586480021cf.2.1796032289793;
        Mon, 30 Nov 2026 01:51:29 -0800 (PST)
X-Received: by 2002:a05:622a:e404:20b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55d768e4598mr586479641cf.2.1796032289321;
        Mon, 30 Nov 2026 01:51:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1133720266b.35.2026.11.30.01.51.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:28 -0800 (PST)
Message-ID: <33a24c41-d552-444a-a67b-9ee3a2469ac5@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:27 +0100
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
Subject: Re: [PATCH RESEND v4 17/20] arm64: dts: qcom: glymur: Add HSC_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-17-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-17-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXyW++2O0qAkie
 WZuuAc3gCIBTQ2gKEDxRhwtOzDfj4GPP4f1KVLTBm2P9dudC1NwpKcW5zEJxwxRCEqvhQkREe0r
 cWDGN0JQ9ohseTgL9jvK54TGWxtkUk41+KeTdGCHIrYyiajFs/1fuL9tyGduhCg9z6lxxJk4skV
 YYCyfqF1FTxjWqSbRdReQzt1y9rP8E7GmPeM3kcW9jTFZaKakHdvFBhtDx99hqacHerCICS+mA3
 HDhhMsZaFny3/b2gDQMR5irpwtF+fVyE1QeCklyxzcv1Cg8lrMqgs9cXByi28kM7o3Kz23O5GKi
 yqG0Lc8BfDbW5/tWZh/CZOu1SzppuTSu8Yafy7c1Rhv1JOnqT/pVey0MfhPtwO9xmw4ptRXmJwB
 jl/hE6K80lQ8SvAK0hz/ibbEvRO30zsu5x/J8JM9AGndDFyNhj5M9x1RjjbHTXkICuyQCDs+4CK
 pjtO3plWlphJmqKBL+A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX5EF352HoJsB4
 03gdsNirvISYk4BaYPF3v3/0OxJ4ulQfAGWsGwODaCugGVcQMv/qw70tvO4+Oy/iK7lKCHG9FhF
 hUecbxR12eo3PCIujDagN0+tKgo+pjI=
X-Proofpoint-ORIG-GUID: njEM7YN6i6WefoUH63M-DVRYM2mmyvo3
X-Proofpoint-GUID: njEM7YN6i6WefoUH63M-DVRYM2mmyvo3
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d4722 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Ql_0gD-Md5tm3pNnaqUA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Glymur the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on HSC_NOC. Without an explicit
> interconnect bandwidth vote, the HSC_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
