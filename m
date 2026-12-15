Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321065;
	b=IK2a8fxaScyJXMsWot7cyt4p6PTt9yDSgqkp5vNnktN7vUWL6453PwKZTB1jARscunis
	 OEfKzxQOgJLKSuFZoc7gpp+iWrBeLiSw5vW0/Vcc4l5dt+I6pRH3F4r9HEAlzMao6QwM4
	 bKJ6Ps67W9mQTxDWW2ZEhupnMTPGii9xe3agE0sDMHM+GQgYWUmMSs4zX1gQ62u7Rb7uf
	 NDkQHBi9msuUxnuo3E1z6f3oe62y5J9jV9bJJdkoZQ12YLamPyu65uRyPX8uJDO/LhNH2
	 v6OiV/+GOpSkoVJ5wQikCTy9zdUo9yUSooppp2WiBVgMk8PbMuQ05wI/a220lpZ/3EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321065;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gKeO6w+Jgn0w/kKIGPIsfRBg0bkm2nc+kLBIxz3EyyA=;
	b=e641PwQh+7I56fRw38+BBqnpG04naQ1ChLppEht+95lmT8Y9s6h1vXSd7oluAa/kOZW3
	 l/kNJTYp83js9O0yLFIFGkPTkvfbDEVEucweijNzoB2BMt7eQ7OU+1r04Y0I0D12WuWP4
	 gDHjTVtOLOQ575cQCa206sbEQxzfyt4wmbKAWKfts7UQjkTSHuC4ro8WYmp7GRyIfATwM
	 xacdzCg++P8Y7hETYnT/u1CnFmatPGgvpywgF+ScWP53u49raBQTy63WQa4z4rAUiBDxD
	 ClkbPEcqa0mDF75BpAokHBTCZxoM1yTwajRwBiKoYGHZvwuQ3aZyccgMyZfp8NO2ibw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XIOQ05S+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=klb2OHYB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B463D606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B463D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XIOQ05S+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=klb2OHYB
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3G5vG2170187
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:51:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gKeO6w+Jgn0w/kKIGPIsfRBg0bkm2nc+kLBIxz3EyyA=; b=XIOQ05S+npAv2J2V
	5osUtuaWEo5RVu/PLNC/TQ/D7ZQF3rf9MPKumMadneiBNYpzR8ry/BPWuDRznc1U
	JgWhrvJenbIBskThhJoWwldr9qXHrt/Qmx8jZxL8OezK6Gwk1V9CWIcSdKQU08wH
	u+YTnA06IUZOXxmTNIJtsh93ZtqeDdWIotnVi64AFZlSo5hTWdjW5uBCQTveIp+l
	qMlUGJzm2YJ0vgSUMgMOcHPXHZRqGMcvNcm7w4oOk79wIneua7AkSJsh+YuQ27Q2
	24pk6W7vtnXiZ4fAEWYqGep1wuFYcme7SRB2raSMNqFrH9tEYLFnXCgjf57mnYp3
	beCqOQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja935t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:51:04 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso424767a91.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 23:51:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797321063; x=1797925863; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gKeO6w+Jgn0w/kKIGPIsfRBg0bkm2nc+kLBIxz3EyyA=;
        b=klb2OHYBgz/RifrBT3PAmbrQcu9iXqu23FwKiaBOm6QHOzaGwFlSOoSMptRKIxHY7A
         tFayOl1mCegJsUf1GQuotdnwK1Yj1yVoEagHMPgXPW145DlhaZFf3wr5ZgjYDcgShJhW
         1h4dyyJ/Gk20+GLN/vgdTrZJqELRGPjAl/x9uGxURDU4FVFhYKuvUwdoPleqVurIhqDf
         /nSmdER2FarXcaLfFWX/xhKnnrEd3Ku+oFoFDl9wNg2rW0ICEWh45dui3RmdYQX72zHo
         hBRo/Yazy7X2Qk2O3eZntcJwZjRR/gievcfmREZbC/UwAtXeQZTpjh+wGVqPPj5236/Y
         6neA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321063; x=1797925863;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gKeO6w+Jgn0w/kKIGPIsfRBg0bkm2nc+kLBIxz3EyyA=;
        b=VgCp/rGFETTiVL3owloHJrCw/CR0qWCU04ZE0ilow+7ebcw5hFgoXhucHZDQtemBWL
         0OjhriXzWW/lrU2jouqdy0bcBzT5flB3E3ykoOFOPRj7NU8H100D9XiqQvAC514gv92b
         n+dEguFIQSzQG7huxRJ5BcWjyGU0DWKyHCOGODDKX18EBp6AT6cknohB7a1CTjZb9jPZ
         XTTwUzl7tew+cfGW0VbtCBfdWEK/uw+1gXPKvxY3aqVWGRd8hR6Yp/Sx1xdrMbc026FB
         ixiTLbRXzp9fvxk1MjoVk5/azDWR1bLnYdwlMg97Z1s0NZcqXHp1VT0yFfX12MtEbhEq
         kiEA==
X-Forwarded-Encrypted: i=1; AL+hErGlIda0qZAcHy5D2B4iqFutWCCjhyKAoYP8tQMVhuxL/k8VfTcIUQ+p0079Dm7eQ1w9QENqcRJ/0cCX@vger.kernel.org
X-Gm-Message-State: AB4q+uEKsPdgWMUlZpNArfNM2p0GP0nGwVDW9eTKkoPlrZCJ+FDV3vaJ
	0XbV/g2ogxqPoQl9RJkfUSoWkTs0KxA83J4mss2itO8txVH/KYVkt+xWH7STGpfnbGqTnS+7WGz
	XZ5ZMQzQ7yZTl6EApFScQK+NCGum+nmixhaxFDcn3ydYQnmObRVm1V3Zxp1zTTm8b
X-Gm-Gg: AZFdTZeBmQ3fRC9Vg4GeSy8yMUkQ6dd5We+ORn7zLr7ArACW4eawxE2TLLfmMvPGioR
	PGHSfS1HlyWlE4ahJB/Nei2EIiHcg9DKaPxBX2CUhjoHGjecC1abFIdrzOrWKlWESMMJTH7lyle
	bC53UTnvFu4BbWbHDpM0AS4/EkPr0LSGGT+L5X5UadUGXRJ1zTkHvyZbsq521DczOXZXJbkANE2
	KSKy5X2xCJjrIgPjtXWHQCCAntZDx7SpEh4/2QePPVtLUcpsBx2PvwTYux3YMyLsyjk1llrQE1c
	m2Hx+CSrXghtYKHxS/TwcP+M7iPNoLAqXHhioDaUseJnVDuA3mlZZ8RxRRC5KUyftqlXw+YmzWg
	g9pwSWB+SgpZMcXQ1OhYpp6gk5V3Nz9dx2SMVA6EId8xzOYGjm6guqFXVoelW0Vu/7YESajyItH
	GZ5FieYziVL5j6
X-Received: by 2002:a17:90a:ec86:b0:3b8:9bcf:29d7 with SMTP id 98e67ed59e1d1-3b8e9fe99b6mr6663298a91.39.1797321063370;
        Mon, 14 Dec 2026 23:51:03 -0800 (PST)
X-Received: by 2002:a17:90a:ec86:b0:3b8:9bcf:29d7 with SMTP id 98e67ed59e1d1-3b8e9fe99b6mr6663276a91.39.1797321062724;
        Mon, 14 Dec 2026 23:51:02 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc421227sm13532789a91.3.2026.12.14.23.50.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:51:02 -0800 (PST)
Message-ID: <6f22ad37-03d4-4bcb-ac37-519868601ce4@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:20:59 +0530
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
Subject: Re: [PATCH 14/14] arm64: dts: qcom: monaco: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-15-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-15-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMSBTYWx0ZWRfX3tQ0RMP4LW9o
 vUgsoh5OQ9oo/LuVKR5khNLVwBL9v45olJJDcrzFNyyu/ytMDzPR0UFpSkIKeYjO57hi2LbqtRj
 mJ20SpO/SGmmIiuCALoFwwoWUL/SlvY=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b20f168 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=UnmyoNk_uxlNfbwS11sA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: FW1PQ7231awk-XUzmXLdGT_FyrdIrjA6
X-Proofpoint-GUID: FW1PQ7231awk-XUzmXLdGT_FyrdIrjA6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMSBTYWx0ZWRfX+/maG2XLocJp
 zA+Iom75JDSzhOQxKnYaQ9AMcqbuMsSB8vDvPiWgBejRvaeINvWg0NY3E+q1SsCHjIaH+uJDSlE
 sdis3BOrA0bnzLroDhnn8dkGKGiGnJrkGGm42gLik6sjrrQpwl1FFT7aY3asxVWQkVg3SjggxWk
 Od1y1ULFSRFwXVR0Pn87Z32WPc19qQy+R7mcfljuiQGc7TjYBQfOYtZ3LwL+NjrLVYsyN3FM2eD
 Tiwo5A8mIerceSaqQY5fB44fzMQYmYy5oJAqCB+MZwAlhWfct50pLcrBYsrw1WfDz4smppXShMR
 eWU/jGJ7Nw4KVquikZxrU4CEUSRYvMnXXqVOAFA3rryEHgioWnd9Z82JzwCB6pzMyW9mMpckHuI
 KJrnyFg4zYOD4aXV0ck2uAT8S+VYhxfxu9t3yHjxxCHq3Qyhhu+/52BelnR/YtEOaytcsMlG0xh
 5URZ0QIbysoqRj5biKQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150031

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the CDSP fastrpc node
> names context banks 0xb and 0xc compute-cb@11 and compute-cb@12, which
> doesn't match their reg values.
> 
> Use hex unit addresses for these nodes. The reg values are unchanged,
> so there is no functional change.
> 
> Fixes: af0d19ea5a31 ("arm64: dts: monaco: extend fastrpc compute cb")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
