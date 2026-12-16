Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419370;
	b=jWivEwvDysxwYMMoqKf048+BhOGxpKCqy2yOdvtHYtm/VXtYhQgzS/jNBUXAxbdMHL0t
	 tIXA5GqJFcFXkRdwELpXE1qam5VZMYrTUeQKRKgtGLReP7xi8f21GQ32SeKr8iuHN0vME
	 IHL7fsCDflETEuhpnxFgWGEWgJSkY4r/znFOHBv6Hjw8xw5+DM0BEyHT81IFeR4bE1G3X
	 barDEkB4IqE1KODAXDrBmR8+6w3+ogFQ+1L2DeRUlxBAGRJUtN6TLV50z6fPPtZrAlsUO
	 qPLPfkczzBaBqdC7nXVk71HsWAv9FedhxkOGdfzfkHrNewBQxQl9BnEei0WBg+fY1pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419370;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xokIggeUdnLxpi9Mbehcl4FuuntdUrl0wKrVE0d7rKM=;
	b=KmBgAWMwWLQXdEb4eopECub3fMXJHxFR4sq+BQEbYc7CQNITDsSnDwelfFJriRgtOOpF
	 sXCfLqsJo0HdMi3om+YKufEceIlaDjjFEd7F4FsGq2zRl1wtNsOdWnqdn4B6SBiFdRdSh
	 0o9s4DGwK+ZuL8WjAcnL8VzGQV/t2gv0Q7Y3xYlP3UemyLBi4xKFtAAdToxgdeQc49ExW
	 dFUyK71kBWsFWvMCT2ZVu1ZGDRNzMdL5crjIWlXayWjR4TicwJhd0Qe+udoY0eAH9ikUZ
	 PJqFa/xPk7pJmPBnzSlsHV8taoVyNPBf6vhoN2Wrs/A01TaqblEukxYV0zrNw5jSbxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ia3bMn6J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=icW88FUF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F0EE606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F0EE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ia3bMn6J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=icW88FUF
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B6Jq3805063
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:09:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xokIggeUdnLxpi9Mbehcl4FuuntdUrl0wKrVE0d7rKM=; b=Ia3bMn6JqDSi2MVp
	axOe8KkxLsukCBDdBR7VpHJAXkz9tasg2l9a7LzfpwLhzg0bCY14uVnBmw6+JtIr
	I6y/GkN5KbKYo5lWRNicW3wpTzKVLlnyyLPAqX3/GQQalHmXvwKDqiqMUfbve6Xl
	N3zDMqqPjl1mkR7BP1tZ1rXW9qbKHRUjzYRBMKLwVWkgc5nanM9lVogo/g1Q8CHR
	Mn8Kq45frvAGpuJ1mF8Ug2OJbYApinJRxQKmKZ2vb1raAX1as+ZQ26BQZzVrCC1v
	UPF7hZe6I3sI0UiOpM6VZLU5A2oC9Le3ssz3YkoyD8WD2dRfEfY2NL5cC97m+HAH
	wahYfQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs2aqw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:09:29 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53635fe2335so3355441cf.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:09:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797419367; x=1798024167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xokIggeUdnLxpi9Mbehcl4FuuntdUrl0wKrVE0d7rKM=;
        b=icW88FUFVFyhzLfmqS3Aaz1tFpTCGNQFT3FaPYIf4AgkzHSzFZ7t7oI03HlDvClzlc
         UQOReyptjgst9iwCG8fd5bzLyQRxx1pMs5sdSkNBEYPt7BSv6gkMxhHcazWLR0yUSoVC
         1x0ycA0nUuZiASCgVYVH7ZqQIjvIzN1X8bSQyo9HH4OsJvza/WRIsxLTY8YGr7BmcMbb
         L/LyNpKe8CrCmOY+NAWVQRMDyJJ52t6pi89v6V6b50ufM9zQzI839Tcfn42dMh2aq5O3
         m4Gnm5Kvo4rRxhgt7W1TI8dzNFt9Ch5vVIccgzACUeo/anqwInfyM9lMW4sHl+PMHVXX
         hB2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419367; x=1798024167;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xokIggeUdnLxpi9Mbehcl4FuuntdUrl0wKrVE0d7rKM=;
        b=MYkmLnmIXlxe1rQe3yI28kdXkY7SYO90eK2BQIU9y68Em7SLv4wa/lD2k883rqnsUJ
         azzusMN1Ac1GFoNrhI4oQkNChQnho25OecW5XaeFQ3ugbCB5XbZhfYMUgtdLPPF1WzQq
         579EBwF7y8L2CCo/+AfsP+9Nby23YGHpDJuiUn3TL9DLIPj6gGYCLalUXkOf7l5ariWS
         w4ZmyvNYNDE1MRoJG3uuRSskWNItbqFzy1hGNzC9SiQxFaLOxenQbftZjGZ3+rmigIoM
         eCN9XZQxR2+7VfgUHRNySoeh+7n99S+N+H2/xQm9wmuoS03Nc64sHzDLByJ4BizeTBEs
         TCQQ==
X-Forwarded-Encrypted: i=1; AL+hErHzThTGI2x4Kuy7ByxnGvWDouRL8C7nr1EF3h40pQ7k1AEb+kemnRGfKxEGMf0cr7do0Js0wEebjrJF@vger.kernel.org
X-Gm-Message-State: AB4q+uGpWDJHE09okJreHZ1Z9+bOlmM+PJmXa571ngtSoCy5IL5s4qyy
	JwleSv6dI3BmvIQXfBOtDoJnD0Qpno71zQbiYDaj2AOWm/yCBGA2vmbLop2zYjcejAZmz71VZQb
	x6/ox3UNwYkZGKYLJXO3EZWjxdC/c5FkawSZ52M3SxhEhHs8xMwZzRGHnBqmypERO
X-Gm-Gg: AZFdTZfWTxrr4VNUr82vzTRb0TyXBTGDrX/aK3ypzFCxMCO/PMPF4OlGkGwOsi7Bk+J
	0RocPx9Lt7FbDGdckav6Bi9TiFeHwCo9Vjlcd0DQlNXQm/VQMdIexp1u/0a3OyVhQMuTB+KHQrU
	AsS606pWNfhH5hyxkps78K1aDa6kuXhOeJBRQFkOEYXrB5s7T7x8qTCY+BKw1O6/z+lj6f2Oqjb
	wHp24z5YxPpxHx0PthWPLyihh37fowMDWf2ipJ08zeKbSfApRk2pbvE3G6poobx8NyuBQF+b7pq
	vNckOJMfypyB17brDDpWqQyI5S9c+jtawIpBl5QlYLNW0yV3SzMpvQUDW7mjbqUqkBxTI+OVEfE
	jRWxSFHNx6SNygNNrd1bsIwwFlERMzuOCtIplk/b5ps1WfJxUMEiyE3BOoXQ/c3lp3FfrieqHrF
	0sodusWg==
X-Received: by 2002:a05:622a:8d11:b0:535:f9db:3b86 with SMTP id d75a77b69052e-5603dca0055mr44264071cf.3.1797419367452;
        Wed, 16 Dec 2026 03:09:27 -0800 (PST)
X-Received: by 2002:a05:622a:8d11:b0:535:f9db:3b86 with SMTP id d75a77b69052e-5603dca0055mr44263651cf.3.1797419366930;
        Wed, 16 Dec 2026 03:09:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cadeb9sm70004966b.7.2026.12.16.03.09.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:09:26 -0800 (PST)
Message-ID: <15135a4e-a749-459c-b672-16d4dde58022@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:09:23 +0100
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
Subject: Re: [PATCH v3] arm64: dts: qcom: msm8937: add interconnect nodes and
 wire consumers
To: devopenm@proton.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261216-msm8937-interconnect-v3-1-ad2442f59496@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8937-interconnect-v3-1-ad2442f59496@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b227169 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=tYIdm_N-uYlyOThF76cA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: A6-75I0XkzmMM5xKvJZ980jjnv5Cjzzj
X-Proofpoint-GUID: A6-75I0XkzmMM5xKvJZ980jjnv5Cjzzj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX99lBsvn+Zl+M
 eGrGtahQ4sCOf6UO+BXjc2xAq5CJUEiYiGn0H8pDnjTNDrSi+NRTalPRJwyhV1aJbGqSJ3OgzsB
 ikll/wuz++Uu5jrzvj6Us/PdqHOdnFw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfXxJ0u5tgQWWXQ
 RVDiqQkuP/w8Wcpxdx0KWVSHIiJfvBfYYYaJR4PWyP43drZ0T6/WVk5i8pwamdaaCPT9lnojzj/
 gbhHO/c7+CwzkGUaBHLFYwB8INzCetDrIMXSGafHPyV447NsTiNHywqAMzlUXlKchNWscy7KxTZ
 yP/gkOge95++R/BYKtvnzSmV/txzvt4QIkeCuhBbhiBLgiAcMJQVa1v0412FbPqJKIRzXKHA+Ue
 VXWpd5GU+Ns6A5LkytuHv0rjDfVBB8Rwf1oIUjTPCYeNyBJ2f+yb+1Su/1xMTj0EUsW8ug8Uwc3
 XamgxHOaRRfa+/p79JyhBWKhJfTeqcvSYiMMDSBCbi5snWiZtGipxRbdtqmUYPQxDEFnhCSauzA
 FyKBlIBNZvAcnCmhhwNUPxadQYC9XFGp/DXo4TXgcFDTEO1Cp8+fBQhLuGFEWuZ6I5951eDt0QS
 id66Z9bplHXSWvGrChw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160044

On 12/16/26 12:06 PM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> Add the MSM8937 BIMC, PCNOC, and SNOC (including snoc_mm) interconnect
> provider nodes with #interconnect-cells = <2> and RPM tag support, wire
> the interconnect paths for CPU0-7, MDSS, GPU, SDHC1/2, and the BLSP1/2
> UART, I2C, and SPI controllers, and populate opp-peak-kBps bandwidth
> votes in cpu_opp_table_c0, cpu_opp_table_c1, and gpu_opp_table using
> the MSM8937 BIMC/DDR and GPU bus-scaling tables.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
