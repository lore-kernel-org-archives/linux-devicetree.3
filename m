Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321024;
	b=Yg+iQlO9rUad+lMHXoa+nUJ1h1+UhcdSDrfijQ7Bx4y28FpCznYwQ1Kx3CT2Y45xvDR2
	 1P4xeY8RaiOjzphRhMZVkTH/GwlOejHgHGzwyS7zqfY2PLCr8+dwzVx0URFvUQlhIunri
	 HvFULcix2IlGtf87ZDBvgOHf0VQTIVNQPNalaewqiV4qSxvaeJ+mqAO4BdkU+t3sQ9hjJ
	 fM25zrmjwR+HQemEBWm02zSyQMS6ZXLWsLsoOoa8b7QDbx7RdYQFTiPZtDaymI2piUlYI
	 s/DNlbugYFQ6xPyylSlUHgOQzLf1pxbushvvaNM2KiA9+kqv4KoiYR4U6GuyxU1mh3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321024;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GmshpvXfCgyleDTi1DW2uaeMMfWA4/npIXKtDnmdN4Y=;
	b=Q+3RybRat0lYHfCDJPnQuC42pqXTYFj/jOw3deA1R3zJDF1ka7IfbLCAeJ9E/i3/2C1A
	 l1bKbMQTwy8R7UYBNSsjD6qEHR/eRcaCp4ajYxgNpvSFEQEM7LK/Vq+cf/w79IWjaEFSk
	 rjukfATikciEwDcA+9P3RhBdSm3ZaMkMcZdUXCxIm1+kLHANB46fZtORgvX7zek6pTAKO
	 EIBk27gD+VqHngraZ9ogfBqkgJRfFgULjCLVbz+l1AHN0zDz5GtwhoLVa9cJ0k4k9Bu5v
	 edb/qHm8vSL9APM1plFlyz15SsqVG1cxw0K8lDNhMemdhFLa9wAP/uzVbWq1IjBp2bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a7zi4cQN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gAXqLg6T;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B5E606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8B5E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a7zi4cQN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gAXqLg6T
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3G9Bs4125761
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:50:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GmshpvXfCgyleDTi1DW2uaeMMfWA4/npIXKtDnmdN4Y=; b=a7zi4cQNsExDKN3Y
	yBhVK5hLAoj1YAXy1cyC9uK5IH/ojy+VDvNGAKa3RS7zkBXCoaJDV3lZrFzMZjrn
	nrN0o8P8SW9NYX6av7jTwUWIPgfC37OsT6eWfPqL8246/B6ahdB3XSETzKfeoCND
	XSO90uFquzPqhhmOEYVoloO9H11Nn9PEzEQpscW4LX9ad2ziFBdBIzvvoeTjvxny
	QRhJL89qkXD+PIP9lgOd4WPxwoATon3qfaCSMk7zx7Cc0lsoDgrsVuwAiNCK/noT
	64yJQo53rpxRKelVqmiamsE26sNTC8SHVKCgn4z/CDbaOGeYC7S2xYakER1caIj/
	otI1PA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf1f3w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:50:22 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so559048a91.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 23:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797321022; x=1797925822; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GmshpvXfCgyleDTi1DW2uaeMMfWA4/npIXKtDnmdN4Y=;
        b=gAXqLg6TFd4ZHwuBqhyM3uIWGadJ/UngEM1878SHkvseASzHu15wYMdvduDdnqvjrM
         dqL4T5QheLpQUsIu+BPkxA8auyrVNR+gh009aIgEhEXV/gCD7u+t3nfa33PV06L9vXk+
         QnQba2WzUbEdYSPNX8dcFxyEtimLzpPu9BISuNtwrGcVwFA4GK2yGLXTQoUc9PSaZ6n3
         P6l5PIcZLdEQ02l9eYeCgN0ELTm0cmZUBxKIa3uFnm/m+wRVnSTb76z47ccCDBEVGGau
         N5tABVvBaSoYuCumQEl2vSFED8wQXQheaqkwj8fsAK8IiRZyhrkc24O0xd4kOBIhr69q
         ExZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321022; x=1797925822;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GmshpvXfCgyleDTi1DW2uaeMMfWA4/npIXKtDnmdN4Y=;
        b=Ag8lNd2F0cqENioCBKJFPXtxVN1xJeH1K6RfrNQ2WSUJ/m2MVp6JgImXzW6NWRjYDj
         /yWh3s8oA3hhg+/UvCKJcPapG1y5+8J/01xJwC0KlFsQfQzEtSdaJSN0IRugLu7BthHn
         LNeh5XAnV/XgbSqsHLjtzbILLgz4SQ1Wj0EPBwhFVaagZsnFRCBFxyCNJjFfs96wyKD8
         l3WG5o/M8uTPwPWTFlKzYsK3ZPp1M5FbMIuQD5cHuLaMcwXDQkaSSHFoxOuUk+ToIGjE
         h7OqAMURkxbXslpwg1Vwg3vbI6whNmRdcIYEO/A4NobPbH50hk9QPt59FGfzvuR8LgJn
         wSng==
X-Forwarded-Encrypted: i=1; AL+hErHBn8tbTmbkFAizGn8w1Pqz+biYeTnkmLZfsmiSOhhfKDPfgdx+e6bVfs4FdHRPVwkVXrDbkk5+aOyM@vger.kernel.org
X-Gm-Message-State: AB4q+uEzPI5T4z9E2Vshqbp1soANZyeOPH1bRh7/nVOgU/5J9WtO/rzl
	xaBMWj3CLQ1pSJvK/6utw5SYgnH9zZIzNSXPgDR+ECXS85zSWPV9RHh+4tiFTfOupZsymGFPwN+
	UfAEdKjwAtXwRyAtGVf4PqQdceXWymInsOqZToz4GpZWS22Xc/EhUiitJ34wT19XK
X-Gm-Gg: AZFdTZcGPwnTKrubQP4ckFBIkms2zBzyUMyFbc5tjjow5R+C9wNLDdboNgfZGedi5u4
	cvKDRdaDS58PFgC1PpXQiPS1TiGdb8WpszvRHHswuGeSxRx8qaAQ3Y4C3/wbcyU7165YPsOozTn
	vvrPTcFx4l17D5ydIFflkz+9pwN+lZ/8zMg24jXPuvnGv0s2lnmgvIlpL/3jPtyW/fYo8twII2Y
	8fg5K5Grq0ueVa+tNWqnVKNIF6YrjxP0k187dLGSRHXhQd3lSeSuUvPpR053rWEphPk+Ny6tr/P
	ki0XgBQ1mAlXLCD+41LoEq5SKUlllsBcPqwAC1kd05aTEeieOE3l/hr4VnWKs6L2zvgzM1zgKkn
	REvxWPddcZIZLhtotno36s3PcXrEfI1v8ILPBfWGs0p4t//SVut9Km7zf/NZmZCXOOPdyXXKhr5
	4QvGEDkRtn95G1
X-Received: by 2002:a17:90a:e70e:b0:3b4:184c:c216 with SMTP id 98e67ed59e1d1-3b9314d8de9mr1353444a91.53.1797321022155;
        Mon, 14 Dec 2026 23:50:22 -0800 (PST)
X-Received: by 2002:a17:90a:e70e:b0:3b4:184c:c216 with SMTP id 98e67ed59e1d1-3b9314d8de9mr1353426a91.53.1797321021673;
        Mon, 14 Dec 2026 23:50:21 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93074d5e0sm1743849a91.2.2026.12.14.23.50.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:50:20 -0800 (PST)
Message-ID: <a159bb7c-736a-4860-9635-3e7f5a773288@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:20:16 +0530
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
Subject: Re: [PATCH 10/14] arm64: dts: qcom: nord: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-11-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-11-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b20f13e cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: COgg1VsftF3KTCQQvjc210Pw8_tdYS40
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX4+sVaL/rqX0V
 +I0B0Cvw6GUiI0iSZcSLryZ2R2wVQt4PAZwW3keg8WSEn2sWutdWwe2pQeqHP9D1YzlzyV+twmG
 78Gl7Il4uZNIl55emnHjEBSfXZ4ixfygISN+oZ3fUYP7a9AAQrAotdgZwlDoCGnSfG3oVUcK64Z
 T//r8IO8CVcoVzuhpN7leOkTSYQ1tVCfteDZIE6o5kQXozgEcxyxKHlJ/F0lRsjwilnPfNyDn/N
 2KbJSzeW7FXbObBMITK1pC5Db9Rz0CjFNVJEy8kSgoPHoNWOx2xx/DKsil7fFEZXU7oQ8kzraUG
 S8bUsYwpVZIpH+dijw46V9mMLgQeaWyXFCJ3/NLdY5SC6y+XNUx8hsbbti9r0BnGGPY5fz+5Y3+
 S6GwM+2Iqr/vR/HW6GoPNNJTL+oD6icltdD6WZjRejtsHu87QLghqvT8k3ZqRU3uZtTglDwX9mc
 toGf7iw2AgI13AbwS3Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX7l9lg8TyL7Vn
 Nf5YCs940MUC8NwTq16CmYCMDmsgbqxD+JoN37sylQHwTWNAzQy9qHXd6RRYQa1arDc26n+Awdm
 mJDnkBO07IHLsn51TKXkSp7BNKmf5iw=
X-Proofpoint-ORIG-GUID: COgg1VsftF3KTCQQvjc210Pw8_tdYS40
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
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
> Fixes: dca3e74978c4 ("arm64: dts: qcom: nord: Add support for ADSP and CDSPs")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
