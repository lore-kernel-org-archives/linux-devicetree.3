Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043653;
	b=lZmDkt/OfrYdr1DVsG+35760PE8e0NKrpq4H2hG8vJdAONYkHcK6T8VwPY5JRdD+7HsF
	 kAyT+M1lZwEPeWvqbTRnQHcPIeMamt9tUgE/DwOKqs+3re3ecsK1fUGnR5bGtLaSpgPYJ
	 vffVc+475ZYuzFP4KeX3r8XYhCRWpeJYDv1vESbZ5KHzXh/s/cx20XXKigK2oHRQMKT1/
	 A8jd9L8iMm9kfxE+F4/fR8eLeBJHSIN9suxDftllyHJPP78ky0OC2yQ+RmDHIrTFFvLem
	 pKsm48ESQymgOCOPK5cc9ch71eRwTQIih+cXUib1c5Qgg4kkawaxl9ZfWjAfWTGj/Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043653;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oKw7wLSJlbPiczohRKjt7NxesILZCsB4TO57cVUk7F4=;
	b=1S2jXFhiFh8cjDZX2Uw/Sn40bO6OSJkIm81DHZuzfJkrV1+sH7vngMizxSXzSckLzLz2
	 QN4/orqbVGZuO3G92H2FG9vgzd5WXuwwUa3FJBNAFK3HmdUO/xhxG0Rwm+TwgE8vek7js
	 0/TPK0QM+G9sGQXTJxSK9iupN147gmt2tVoguVtzdsmK+8zKRxyczbsKLhBuhuo19EzyT
	 lZ4rDUoy9SPEJVm6O3H7zRdIuITYrP2npKDHgnrV/+rkjmTNR4AdCY+/p7zJoR0mIBq5u
	 /fdw3u5v1tVDQlQMKjDAMw28EW6g0QmDX7E2RoRF2/B7gGyEbwOFfnVx+8ZS76UbGqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GFCDw4Fq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FmKvrth6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D555F606A329
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D555F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GFCDw4Fq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FmKvrth6
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9XlK13935663
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:00:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oKw7wLSJlbPiczohRKjt7NxesILZCsB4TO57cVUk7F4=; b=GFCDw4FqObou5Mt6
	kLhXTvf8LZ4p+GcxppFyqYm+Bt0EZfNzRmpkC3RcWtjfWoXnHz3qs1s+Q2Is40cf
	ZIc00oc5WZ3xYWA7If1MED1+ji8l37LW/t83gmESt/GSm20ySvkdlR6SAfdLy5mk
	I6MkmN2cxEJLKfs4DkvnTZ6Kc09jvNeB5qufTSPGFihy8/cMcygnJhuIqPzDJ/8V
	LdmJnHHRzrFkj3tavS2Oo9taYmdmUgHH7UzWX3YECM0xsqj4Pta+QTiL+A5viDZj
	GCG6uxnGddfRMqyABWSLpbeIR9C3uiX8X/wqofniqfFeHfqD4pvNEFLvhEbde2Xx
	iCqfUA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyjw4m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:00:51 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94993a54a73so92851385a.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 05:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796043650; x=1796648450; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oKw7wLSJlbPiczohRKjt7NxesILZCsB4TO57cVUk7F4=;
        b=FmKvrth6Do87+frizeS97LP3zSpLNVwIsOWGTcHd68FhdB1BPehH3E7oSjmXl19yAH
         9qQZcZ8qszDgr8578NIyJ7YIIZlCa0tMruK8+PJTF0O0IHJIamUlHvDU+eozFAup5OmJ
         mGm+dM8HI3aRZuMNXx4r028OwHIcjFR/nqtnv2V1i8VKS2KuHCWRe/WORErbcXQQwJR6
         hIYOkO84lSX/62Gwju64lGMTmr2Za7Srwh++X+xoGVkBdgJ6N4PiqMQsoHYnrEytQbk2
         lvgpQ4YRCFxfaNf1BjOVqA1FUfIT7EkqhE6hImrtKfodiCLVD+JS3LAgd294dCoUWvCd
         9WsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043650; x=1796648450;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oKw7wLSJlbPiczohRKjt7NxesILZCsB4TO57cVUk7F4=;
        b=JCnAUnnbEDJgGmzeXPxevOBeh5aJbKOlSkVi0UX3rGIbhsvmZdHpEpAxDibAt3+1lF
         mnDleU77u6FWd6PxS65v5Ycp+lvRoM8GCowiKp9qry9I2/nvSsI8qAofGEdquBd9FbFP
         L2mapJjWpwdRftF5BiXAGQGdgc0CoEXS5cqVW+v+WODwMSztT9de22LIcP2XsAsPvUiR
         3SboMewwvRvW+oDD5URyyn9seO2UwLnGcU5kD6z7U4bwSNAvcl/1MexCzkJ2STT2VWAd
         Kg/t7DaG/KxsuhTOnozMIWr1knBUP/rWgg9mtcc8rrfkXbGPgbf88nOFsbPzjxbHdGfU
         psKg==
X-Forwarded-Encrypted: i=1; AL+hErGj7qzasvC4gc1mM3C0AJXMltuAxcVX/fab81yABd/c3bMSF4wD8O9HkcR965ijo/goc2jewusjBTlB@vger.kernel.org
X-Gm-Message-State: APuU4Z+cvRZl1T27zoAfZnvv2YJ4dT8WXyGBXa1S/KYpegYQCIz5XX90
	CzXW7Ly3yMNKGE2iR3tvdY9rY8fl/E2phFL6Xi6mKBS9zFLmqu3OwpM/h9jvQ/pOXYcn98TF9yf
	ddZLUjdHEKN4W1KK2u5jTBcOrfWcnrTd3lUbdBg9RpzZtlVNbUQ/6pI6uVvPuxVa6
X-Gm-Gg: AZFdTZe+1O/+kmgdNjBzJ1yv459hcXOpc2ArDQw63t1CdO/si6wt08DzmdSsqRw1dUr
	kY2u0QhgfudnO6GfmR4jriSavWVjCRtGt8u6WonW8wakNpL+unAJ6U7ZhD4oCGAKeppkleo655g
	GTVsL/pONxTlWOvBJ6f+YeuSTCFF4l4XqcU/l/nHZbGBYoqdaDvXgccM/motias9H3vaxEYDpYX
	aTxR3spmYkcRrjFlRv6psAoX+D+Mep8mFC+OSmUajpEX0PI5CUezvTki4F03p+O18T1RH7FZ7Be
	5kcCz92tmq7QvP7p1jDR1QAU+0uJhmOc9981tMe32W+8cvI+VdjOU/XmP1K9JhGrcmKgqrLJ8bR
	pmDyqKgI0Cl6asK3nJz+FtsqLiqIy9W+A8O+PN0xA0aRsnBosTkXOA7KOap7Z0d/dyVBrcUo=
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr6236252485a.4.1796043649903;
        Mon, 30 Nov 2026 05:00:49 -0800 (PST)
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr6236241085a.4.1796043649177;
        Mon, 30 Nov 2026 05:00:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc316bsm1148021366b.56.2026.11.30.05.00.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:00:48 -0800 (PST)
Message-ID: <4adfb2cf-319b-4cb3-91fa-0c956695c32a@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:00:46 +0100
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
Subject: Re: [PATCH v5 2/2] pinctrl: qcom: Add Netrani TLMM support
To: SignKirigami <prcups@krgm.moe>, Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261127-netrani-tlmm-v5-v5-0-f60f7b45c3dd@krgm.moe>
 <20261127-netrani-tlmm-v5-v5-2-f60f7b45c3dd@krgm.moe>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-netrani-tlmm-v5-v5-2-f60f7b45c3dd@krgm.moe>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfX6TlI6oJczzyo
 ICCxRp9AM/W32zAZQSYAsciyxBfS457uh0vCzczUuzwJxa3rZp5GwjU/JJhg6QB+O4LMb742mJD
 rQeu9xUwtC8oieXlt+yzWfzn2zEgZUHCsI1MuEZrhBttM3sRYhplvcohwDuLaUD5Ug3AfIZ99Mb
 HrJdDu+Ey9LP6K0oGVDowPt9le21u5PH5s8Ze8qWO2f7fGV+TlpxlYNC6EtLK3RXtRfi1Jqzu/q
 ogJ1WRwxRHq1eWm4xjSnbFXoMmau4H0aAgrGttkPEV1c8cZJlSn5z/yac8JcBu7iLVxnBBXiRcB
 gqRzrJuYF4+KKY+bBk9n39L3pjkPyuRwHG/BeRM24bcs8dLULswyrBdBfw2DK1Uo7byZ3OZ/Zr7
 6VQ79k7A45rhrwzXrLXMejj7Lqt0sTPpbUPt3FvovPd6/ETpITK3/pLFTdjZhozY8ODQmz4nP+M
 sUodfVFZLCL7KX3CI+Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfX4BKWDvk6G9Ch
 7Q0zC1WfNPjMt9hIGhPz4cFKdqzSN9+AhdUbl3Px4qtric4aaXqprZVBbQGYeib5TRRamIGKN3E
 IjH5Obi4+uEliUHQoGUEODIzdlCs6iM=
X-Proofpoint-ORIG-GUID: rqUIq7kVLTWmJyyMQEQXQatrXXgbN5m-
X-Proofpoint-GUID: rqUIq7kVLTWmJyyMQEQXQatrXXgbN5m-
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d7383 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=L9TtxRHmsHhiT3p8ir0A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300051

On 11/27/26 1:51 PM, SignKirigami wrote:
> Add build support and the driver for the Netrani TLMM controller, which
> provides 142 GPIOs, pin configuration, eGPIO and dedicated SDC/UFS pins.
> 
> Signed-off-by: SignKirigami <prcups@krgm.moe>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
