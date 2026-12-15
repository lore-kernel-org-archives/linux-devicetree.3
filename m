Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320791;
	b=cWZf7ICIcYJvjpBY4BOK3jd9VtEzbptFQWri4hJ/GDtlO75UTYl0GDFziEUzgkphN/If
	 6aFbds6AZJYefdd7msu7cLObah97IN66f2T2iv01aqcvUwhrjv5md55G/DUPS2TzpEp13
	 4fec+jULLSjQVtM3ZYGqLPKLIIUPeFpD1E0en4qT6P86/sQiKpw0t+tWTUDF27qKRKI4d
	 nUCGTi4bhi8kJJrt97OPq/Su29jdr7Jl1SyHVrkmPbc62Nf/13qFW4WPz/TurAXgU5Gxr
	 KO909cTO2e8NUMBJ7mmCqPOi5pxUctbPYQhqmzglQ/noEsaXhUoNZd/rGt7mEUUzklw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=14ogeiyJg4aBkogV2AmyC2oTltlK+81wPZjiuFL7slM=;
	b=i6IHmawD+HVKA8BezQh5ff8YoWd+VL7gKIcQHAD+yS+qd4cZ88IkCaPSxEE3lgUOYHEw
	 z4BT/cFU7HqZ7hztBfRhMngXW/QtTIXsXkdfb1mXhKY0OlTNtisQWTZWMP12XzjeoDwet
	 i3GXJuSGESdZd2LIDNNzO/2H2KbvCL/SBZScxR2XZvRsCV5W9K8lftyjlLC7wyCfv/kuo
	 Ie9QJANg38a8qCNKZiPXObEv9uUEVYcbSYK6FmKQWSlEy6ky0qTv5DQAtpynJibsVZssP
	 65YpwylyPLKty7wUiFC1RK+fjB7vARdbDkU3a/yjYapEkn4ymSc3QFbZj1gvbKUZmyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Y/r/F35L";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FYtwtKNb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA44606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:46:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBA44606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y/r/F35L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FYtwtKNb
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4tvZx1465466
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:46:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	14ogeiyJg4aBkogV2AmyC2oTltlK+81wPZjiuFL7slM=; b=Y/r/F35LoAYXwLKL
	CR0T7r3rwn92P58Jf6mQ53hJnrTqIhJ3KnVsLzjH7v58yywpH15iDNSRpvs2PYFH
	HnS7aqOkrkAvoqKSoo1Q955ceOs1ny+8nB5O8lyAr0NO6Uo8FLSe/rKjMFJnNgEB
	ODfR6xTnHzBS/q9yLJic4R/o/VTHeDWvtfkRZIIjbG1v63vEV+Ftbofvo8TUoKJA
	La7iztAjxWkG5ecQVC2l1/ZYACQcvw7advZxc2VWQdMz3hHntZtfw/4zuhXcP8xM
	Safb4WMfzsrOVrzdYJlstxfjrNS3891PzCACtvG3T5641vk+E3cPlXYDbEJ2/SXh
	CfEBKg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy40jx3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:46:30 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f3fd180b58so8538485ad.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 23:46:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320789; x=1797925589; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=14ogeiyJg4aBkogV2AmyC2oTltlK+81wPZjiuFL7slM=;
        b=FYtwtKNbmjnEZxjR7qeWLP5hA2jaX/SG3FoYtOugDS2LfqLjHcmHZDtGOyxwz3tv+E
         cB+DgmQm/cZfhb54zN1E1WKOeYhpbn5SOXcZCg7BwgKp/UYUga8ri+Jw631lTLjKhRin
         tbsAHvVeLIHFYEBVIaVf25b2BLRONl7dQsm+EikoCXLtjNg7gtEyF9d8JtrNYhmgdENS
         f9DPHKWa9sDQw6Mg3vXDDT52KoAsBe9z8L8RQXorGcho1uowpJlzuldRzBpD913IWoa2
         1nfqyg9CYRBgOp7kRBHTxuD60GbY4OWSnhsWZG5/HbjzVwGD7ZBwvB3V9vi4+X+6KmcT
         shmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320789; x=1797925589;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=14ogeiyJg4aBkogV2AmyC2oTltlK+81wPZjiuFL7slM=;
        b=u+W4eWe2aGT/z9xWPteNwRDydf1Dn9vS8EXEy7gO1tT9w0ejELKQ3yMZ5gnN/eFqgW
         +ih4EukpYGDxeuFkXXf/3RtUwzfylbdrvgxl2Ufzq7F/e7rFNrNfs536SAnQsNIgQ6Kr
         MIT/yp/aARwlaQwbrGKWUbJymJsofAB71Q1Y8BLcycKGSSfwoB8G0Nub5Q6cFnTlBv0k
         FmsgtwyKsFEcplxMo/w9gagzJ3dtaUx/f6Bc7Ln2wNm8z/pVKzCPZKO5A5IhGob5jOLS
         gxbHoirEVkD4249Y7mkmzSN5FF9mEJZ3Qhn49ypWKYGvPLxZ7Ysy2dht++nvfTs6W/Fh
         hi1Q==
X-Forwarded-Encrypted: i=1; AL+hErGsWzR1b9gCadLPudtwvtYZKmuNVTAXX5ZYakA1HGEhjw72daWtlhTmYi1MuxToXTGJNvOOg4aMAOID@vger.kernel.org
X-Gm-Message-State: AB4q+uGNMoBHECUEnWbe5iQIV+wDQCPhZwVR2wk9Ky2SJaa8SLDCl+XH
	pj2GcxAIfbBjVRGPY78lYxJ8hffDab+5/vzk3qAkjSKHOV4BFmtW23H8fzmyAmSKgA9Q5OZTscT
	8yJ9IIBx49d07HrzO7tLNm28huQK7rMHFdCu1HhGEMkHVHO9qq8eQvd51mukmynPM
X-Gm-Gg: AZFdTZcsjZ/HON5GYlcujUTXzAEdTs3IqIKjyQGEEqTJmQfclxPuB+tstSI7Bh5o4d5
	bR4Mi8eg9AtkzMGWq3owQV2wkT7Z2jmf6PYpp9F3fuB0KbCtHTTKansPUd+ZnOj8uLv/LPlWqOZ
	BSkRzV3CPllcmoRbqva3b95Dwolaw4lsD6cZtpL2tIZNgZFAoRKZ57YUJane7AkNpoJfGGVYfJk
	3oUE0LzXZrjBYOh7In3iuWleCJUsn0/dhjRfN3ksnN7tnFWmd/CsIrlH7ZpPucnHKmSIGHkLKvF
	xfUkAZ9AdgKxqfM7jBTHYjcd+N5fnhCjQotcx7JgC49QBT4uaSUF5swPEVuvj8Mhpzxzfg+HujM
	ogOjbiq+QKJ/2BU8l+we9UQjoiccwFCdwyFHbZ2qCxdONFTDjLfACE7IYJLh9x3KzXcesrtN21d
	TSkr41AeYHrJSq
X-Received: by 2002:a17:902:ef4e:b0:2f0:6576:2815 with SMTP id d9443c01a7336-2f4a91f5750mr67085315ad.1.1797320789315;
        Mon, 14 Dec 2026 23:46:29 -0800 (PST)
X-Received: by 2002:a17:902:ef4e:b0:2f0:6576:2815 with SMTP id d9443c01a7336-2f4a91f5750mr67085145ad.1.1797320788802;
        Mon, 14 Dec 2026 23:46:28 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6895sm10353195ad.64.2026.12.14.23.46.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:46:28 -0800 (PST)
Message-ID: <3eeb8775-ab49-4028-ad94-32cf3478325d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:16:24 +0530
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
Subject: Re: [PATCH 07/14] arm64: dts: qcom: lemans: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-8-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-8-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b20f056 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: Q6WMqnffgtdWXubARZNfSRGv_9IF8D_R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfXyvBtAZJUp07s
 P9bhpRqKMM3c4nkI9YMDgyTXyM5L6aHTiJ5G3Wrt4rk2uNRS3f3uKOcNtroOduPkVxtaXm2//LS
 EIJUnS2jHO7T7N+a1r6m1sKchggAkiPtcNllU0/UWAZXfBfmmeNbtLISRK9nrPRFrZrhhc/v/z3
 S7GgHZjaMszbASrBJ0ijdlQNVCf4yu8yYkDwWhytQil48j6dz8rVz3OONnaeyQeQp3LsG8MHajF
 2tRR49apZXmh2xQXAekHq41r40oBp9ao9PSGNBYmI9/lspVn7NjLbMQWrQpH+a2/06D/Ce35JTR
 rBeQrSu8V899px2AQiFR+dhUkHdmnM1Bg4ZoiaIAWHc4Yg7Y2kme7KfzX/k9TxD+4yFsvnU+9Xy
 +i/526iSjynLGyTnvONMFkJspJOX9DkxT2hDZ2iiuEdCP6N71oKqgRraUPUNZ5XqTnbl1sDZA+Z
 PGkGsgG9qMbPQ9W0BrQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX2mD6rHOxNpzp
 DEAP7X35Wt63qKl4LwY6ZPwx9/rWaWEEj1SGQPcE+t9mp4rrv+6cxa7SPc6yUQj1eTNRM/lK99C
 MJIa+uR/Q2Oyd5BmDEIp/N+0J4+KerU=
X-Proofpoint-GUID: Q6WMqnffgtdWXubARZNfSRGv_9IF8D_R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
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
> Fixes: f7b01bfb4b47 ("arm64: qcom: sa8775p: Add ADSP and CDSP0 fastrpc nodes")
> Fixes: df54dcb34ff2 ("arm64: dts: qcom: sa8775p: add ADSP, CDSP and GPDSP nodes")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
