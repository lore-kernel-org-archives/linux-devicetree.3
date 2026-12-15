Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321058;
	b=4Tt8J3orXyrW67ZiB0nJEzofcBV733YBNVp7Ya9lfDgNyfQHt2h/KYI7e50Pb5k/G4xV
	 twCvjUd4ZA+aqNlMsczCwfqgQE8avcI1PV4Me/TRQJ1P2STIZ1y7sXJWxC8zcBGEqicwd
	 PYfDbubaN7RbmaffE39LXeOD9t40zGMXN8jqVn/9kx+SFY2tjzps0kNmBlKk1p5b/kVwE
	 RNfGthnWGOTes0DbY67p1Na7yRpFx0cqNfc2g8Ux8asAq2wAOR0pXixrhSxAytelLKFDr
	 S/aJKr0/qAb9a7k0Ud4pYE0dUb9idtuJDdfz+5G3EAUhXlNLMaVEO8uUgber6929W6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321058;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nzg3TvwAQd42gQ3mN206mIlXmYMIXTM3+07zHYxDHhE=;
	b=0MjGI9FMeNhUXQaKqTPxnfA2kHLCBfS/IWsr95F60T27DuOB+UuzNAM/6nFn2pUaRLaQ
	 rzXL81ptqtrKi3XUdpLrkW3SlE3xPWkceftIgg5tbLPIUVC0SyKwsL5TsqtSyNlGY7fk9
	 rFNdjTovtCmBjadXGuFw/Pc33Kq2ISjEIXSSvXeU9BSf+0A7XZU5xWifqSIazotrW2vvM
	 1r/e/wej9dBoh93cnAH2NWMmq4PSwJ8Fs1VErJNbo42mlA5IO9FV1+N0iCg1cduWJZUDU
	 6NL6bgB8SmBeFEw6KZQIVxovUqPsbEBUnKw9f+nenRkb3yoyiF6LXpBWqvowWhkwmQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rg4zDYkB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahnsuhPw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A28C606A326
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A28C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rg4zDYkB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahnsuhPw
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U2UX2433778
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:50:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nzg3TvwAQd42gQ3mN206mIlXmYMIXTM3+07zHYxDHhE=; b=Rg4zDYkBoN4dHoGk
	oDzncyR5MYQXscGzl69UVGplkmP2UfDeOGvXGQ0TgdYHGf09qx+x74RpcmbrN4Q4
	9WsSmo+lwj49dai0wPPZcbVaEvC7geg+Hg3aOITiC84C62pyKDsPZDpYagW0TKaS
	8JgotTE4nRVjGSaD05FTLMIRj1KIFb0QYemNjzfhc8objKxlJxmZSZhxfMckAm5p
	boYH9EyU9dPacTV2G6h6Jc//zXdibGitg+D8Y+3GgcGoUQYEdXnZqN8c/d0JRGCS
	I1xFIpnzSHViDpc5rkhOBJ6xF2244QNqpKTqwYDQKNxVKoa9ekERjC3l9sJqKsO6
	XCEinw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e02mm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:50:56 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so608674a91.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 23:50:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797321056; x=1797925856; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nzg3TvwAQd42gQ3mN206mIlXmYMIXTM3+07zHYxDHhE=;
        b=ahnsuhPwdkLopoP0Bx8sZJUcMxgbeB8Ls4IIaV6PAzkXM7nV1CyBgJIzTU8HrDaabx
         TMaCUIj9UaSHJYgu87Ze8LbA0xYa9lQ/iUg9+qQD0dgl2syo8jQY8Gz92Xr13bQwi9eT
         nmQBqeRXleF5lvVGBufcesH+tEMP/sAPMWaA9NPvqxGc7T8SO8wOOmMWQDWmjgt+nJ2E
         ZHx67TuwZmwDZaw5OoaImyD+rJzRhOjFZReLWvt+4zfifm4hj4wQj8GlKS92fMf4UeDH
         rDNoRA6IPXhZ+4vW3lQ4Nj3go5TVx9X4h2hV0oEB+w18TslPdNnrO0JmynqmHIsBGgWw
         anMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321056; x=1797925856;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nzg3TvwAQd42gQ3mN206mIlXmYMIXTM3+07zHYxDHhE=;
        b=qOOOnr3TAK9bXFIjJBkFIC2SQ0EQKuh9p+wnkqqIPMXAbSiUKYSnhZ5NnOiRrg4Tov
         cyw2BSzXYzhPT8jnqDIeGfAQ0Ip3REbFZ1ZJn8RJDj4tpeThRawlGsP8pHGjRe90sijw
         R/Qfp9sKVOH6iSLTUr4QZGxPir+Mqu7TsuFzfaS0JIYxt4dm/iTKErZ/IXBIk82bMpro
         eiIWnkfbs1w4Au1z/MVCiqV0shU7+256/Lfn8PxGmsLs0t9rG3A27Dsy1F0NXOU/9rug
         Pt8n98JX405YruA+zXUYtEp5KOFVwaZc9tM/Z8jM6iI9I7ElMSNNsHaQsrn+CENbH7oB
         7RHQ==
X-Forwarded-Encrypted: i=1; AL+hErGX6A5JafXxZSM/HxcAYcmLOdJ7N1vGmbyHQedI1eCPSINEDHZtqIsgTFmdc8/UNcQcp6JMkYWM0Z2J@vger.kernel.org
X-Gm-Message-State: AB4q+uEhm/T8hbFKjiaBWghbwyLmuPZd8OtCiZFPrRGunA5kNdKpoNFc
	dRPXzi4arQr0FAmWxNW525C+o8bBg3er+f8Iezs21fCLSpCSr6byMv/TAoaPbhdtjY6oaHO8CH2
	wM9HKbH3CEptCZ849PFQOSln56dZwus7/Jb+RpDReecQhQWh5ycmXaAUrE274kMxulnJdx7pf
X-Gm-Gg: AZFdTZfzNaKHOEzV9UZ9jcdEctv+hVMYOxIHW8ClMDBGFZ4qEj4rtDTdV02Cdp4eJxl
	RY5P6F8h2wnuUnMIItFuuRkFDkoCNCm70KBgvxqr+ANblwyMNuItbrTKcMh+h3ZejOfFnwOKSqf
	60RTXSAw+V+EttZOSmKJwFereMrPKd4SsRda6c8vZ1grFsKgMqwGLPF9PnmrJlJkrhqFgT77xdj
	9yh+M+6ZnWlBavb0Xm6uoQHgbL/nCRuYt3TLSCkiMaqGKyV+1DqhZkXX2Wpc+P8RHIo5KLf5iPr
	t3+vWjFWKtfy+a1yAKb7VGFs6Mw3oZV6B8opdVkQ4mfwIRwnruRCOxoAJyr80F8ENhCEGrhUSvD
	3MIS4EUFIe9mZniJE9EhyKbTCg2sRg+DrJME47aNYPJxBWu3TBYyLT/nfdRvqQyiirYip6NZ20L
	4xlTg5JILN21cV
X-Received: by 2002:a17:90b:37c6:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b8e9d2be7fmr7161821a91.3.1797321056027;
        Mon, 14 Dec 2026 23:50:56 -0800 (PST)
X-Received: by 2002:a17:90b:37c6:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b8e9d2be7fmr7161803a91.3.1797321055569;
        Mon, 14 Dec 2026 23:50:55 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc421227sm13532789a91.3.2026.12.14.23.50.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:50:55 -0800 (PST)
Message-ID: <989149d7-958c-46aa-8a49-df97463f08da@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:20:52 +0530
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
Subject: Re: [PATCH 13/14] arm64: dts: qcom: sm8750: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-14-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-14-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX+m7dkkKmPMHW
 FQjBrJwgoH+rdyUriwpla+iX8R4tFH6zqdQu2klgyNWgSwrjWTG6ClFuUtYumla0fbTL77G6w4N
 AYYWGDUF2DDpZKP6SSpDoRvkm0saWJg=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b20f160 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: ek0n9g6E7_1KsMD6DOUYRqo0_sH80-90
X-Proofpoint-GUID: ek0n9g6E7_1KsMD6DOUYRqo0_sH80-90
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX3Iktqqa36nYr
 AC/6XCFOksEy0NHIIeP5RPpeck4UCY5qIvYv+5U9KPU4DlvBwfvmoemB32KzjFqfkj1zAdlBWP2
 NELA6IMwfLT50WisQOpDq4WSq2khk7eqi8gO2OBZ9yi7kC2yS+RCGbSOtS86kWYhmx5bD2AYWFz
 Xlat+fIiDC2CVO4Ssh6owyu52BOsyJQOXlNz/atMoLAg8voIp9EUYMIGXKNuzIfrH9EKdmC8skh
 0wcCDM0IyRhqpYcX+XyIqNIySqwB/bG+w3TW6SOioLMN6nX4GrUAMquNjSxZYMCDaAhY5Dk7IR2
 Mf9J8XGI0MCgkwmHKtdOm2xVlPISJjOEz/Iq3IiyGNghqDCbacq1b4+cDt8YFlqWmYbr2qQYgen
 uBkg29z7m78kAaRsYvZswhGDstI53UvBTyvxER9xEVru8CgV6qFNLEdv2L3y0SREKbpugUqXkNy
 T8ygHTvfgxBATfc5j5w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: 58471055ae76 ("arm64: dts: qcom: sm8750: Add CDSP")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
