Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424738;
	b=lnfsLBtf1NTh8LDoyLi6c+KIehXgHfNAilDCAYf+KGlhjrBu2CaqszkcwZmtydxRtcU5
	 p4XM8w4kA5+BudovdH0g1+cFEJIgAZno+k4bPIB+ThPW++lUOzvqFKeR1sP5DUkFUVL+p
	 aFb+k29UWjdAQFyvwr+Lqk1WhlNSc9MDchj2DvUqaREWGGBkUDeNMtpMiNZvBtUpuXWNZ
	 dUNGaMU42cjSHKdvqoFgGWStCHhTGmoRfl571PS4apx7SB9ItFxyax4PRqP9VZxbNwJqY
	 CO+NRoi3QBEVOzXk75h3DbJuyh+1v7sQjQbXZK6ei7sUuIlQYy8SRt9Anw0EjvVYRDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424738;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7wb+Ho5G7DksE4+EEiKBTETSLEgrTr+Y3uaktlfbYsM=;
	b=36tIhy6mep54py2TK168yRYhrngMGmRYZ8lB4k12dmUn66fl3B1t6A+FTFmWp/lL84Ec
	 2Y3egAt8WbEhKMC7yFaP4/u5Wk85su72ogs9KctcKbob5fZcnE4uKVoWBoS1gmV0WgNW3
	 mBlPdypcfMckglf9dcNOklJ8odPs+IKsrgYQs4gc7pRTrU70oNlIU95nqlzUREYDfk90c
	 o4Nz6VfTF5jS0aZyAjn+n1nBF4HYes8fkGK/pZCcIjDYAKEqiBgKdjZexP9ggm8VcgxE7
	 mcCvDEx4LH6qe3hFMQYHSpyRPe+SKbKPAolQaygf17njKXLCVRTp52tE+7nhcm1h9jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ktsHLO6E;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9ngSAn9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33819606A32F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33819606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ktsHLO6E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9ngSAn9
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbDDd088760
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:38:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7wb+Ho5G7DksE4+EEiKBTETSLEgrTr+Y3uaktlfbYsM=; b=ktsHLO6EM6wqP2te
	q6vwGEtMtiIZjb6mjwsn0UZG9V4TZP4EAV0418tsjSRYRcW2j3BZbO1gluThEjvJ
	eLx818OdBf4JQnlbVc5l9i5MTyn8najf+18q7sVSpSNPRFqgwfrn5lsyNUkNzsgy
	xRGc6NeDYLqCyBaTm+7z/HPtAB12j/AnA/9h7kj5fR0id6VWrEhftvk1iwO5SIBj
	NU1YGX5Hg1id38yv2W8mcJsoqnPV70s9/PdvMszWyiBEseH8jp/0ELNbbPNmOTkt
	xkvFrDxdNY2rD7tehQHpKviSkgOevdIvkZpK+yC9nFRFU4uwMZyyLMvLCuRJRZVh
	UGvIaQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs2ngm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:38:51 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e7c8ba388so2659641cf.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:38:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797424731; x=1798029531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wb+Ho5G7DksE4+EEiKBTETSLEgrTr+Y3uaktlfbYsM=;
        b=h9ngSAn9w8W7sJDrjzDXIzjlO769YzhYQuUDbxKtM3Zmwt1utgG4K2VfdkOCQhmXSx
         ZuD1HFwArifeM1wCZH8PdZoo1BUbRrvTm+71b8Ge6h0/Vk+0xyRMlGJ6q8vMr/Uaig7+
         WrhYUCkeVCFufpHR6ZWHUZBU8KJZmhkkpxUssGjWBzcF9OshY6klF7VigwHhUqeAfNoh
         BxWD2p7AScAjjg2J0ARhYbr+5zRxpJWPLxupNdaF+t5UkSrDJWuv3VbFR2vHfvQktwrF
         CS9OPqqq9Q6a/mEB4Dnn+xaI3BtW+YPtkmkIKwABaUyfT6i0eKCjKS+TZ6Z7rVkkfJgU
         vmVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424731; x=1798029531;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7wb+Ho5G7DksE4+EEiKBTETSLEgrTr+Y3uaktlfbYsM=;
        b=Xr/M6y8PBOzjdpVFsDpoOmmRuiE6g73yrPXOXzGCaumQ+NrdrTbETeWe+MZooDBnn3
         juLoL9B37qZP8MgpPL8Ij2vm8RPSwXguH/GpmVRf1B9zpI3Y8sjhwS4TRwkZCgrSdBlN
         KHqLVCryv9HLXbY0RxU53O6RXuMyFzg8X4ZLvsKXNs1z//BsD+v5fv1Oi5m6MhWotedq
         mM4NE+ijI1STAJKJ/3m8pCApzJk7GbxdMea+sua6T4jySu48aojlW+zKIcB4AU0mw7Oa
         YP6cKZOpvSmIPfFhfwCNdzW4lRy84EOKRA948aMhl1bGKCs176CCKVtoE9hS8vmePOkO
         Syyg==
X-Forwarded-Encrypted: i=1; AL+hErGSt2P+0q+lZ4KLgFk5eFB6pQ28i6LFZXSvtCVmNWfXWfSYI0DSGCvpkYT87G60Ai8NA6HTLhrONnMu@vger.kernel.org
X-Gm-Message-State: AB4q+uHcG7ciNszn+DsmPZ3spbEfozN1S8LeaVHqYFkdCd4b681KTR0Y
	ETa8B+fRufU0fWPhM3nieMyRWQbs1YbeH7j6T6HGwoN3w8p5xv/Jf35ZdvcKmR5F5JrD/mWEItT
	Rk11Yx8yc0Rpa1VMObEINOu8Cw1+3GF+R/8SE5RotloPvUmBUxJvIf5PehhI6mGW+
X-Gm-Gg: AZFdTZfzRv3EWbH35Z1RJiLlDjnkwxPIQSLjLL1RABhFjsvPUei3+ZVsDZXPRY4XOop
	zFrH9zR8nNn2o5GFYR+71dnb3KAG9Rz0ecRlEvreVJN/v725HEByEJuI/LXiKppr+LVFnGJNGsd
	l3dsMmn0RzxFUgkRFRE9ndb1Ew9qqs+VBacXFSop3obA9JsEwSHxrTjvDrfN3Wq4lm3zJEfGXca
	efPWkSU1U13GfF+mcXK340B1Q+XAcjWaeEREUaULT8K+avcuqz9hIivP0qsi2MaBjrv/GKwQL1A
	Y2gah/lCwoj8CS8V2AyDN4hZ60en5jD1TNoJaTiBGuQEsO6YGzIZnwlZhjVofbx962YjADVzYPv
	YWPEJ1IpsIMqGdXvYTknxQQ0iHz7pI1awnnm1x2hwUH2lIXUoD1U883idHPmwG1xF0499kO1wR5
	ZE1gwLtQ==
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-5603de02fa0mr57802481cf.5.1797424730945;
        Wed, 16 Dec 2026 04:38:50 -0800 (PST)
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-5603de02fa0mr57801811cf.5.1797424730226;
        Wed, 16 Dec 2026 04:38:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036260f5sm1835443a12.2.2026.12.16.04.38.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:38:49 -0800 (PST)
Message-ID: <65efeea7-be7d-40a7-aa85-cb7293aad1f5@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:38:45 +0100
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
Subject: Re: [PATCH 2/3] platform: arm64: Add a driver for the EC of the ASUS
 Zenbook A14 UX3407QA
To: Alexandru Serdeliuc <serdeliuk@yahoo.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261216-b4-asus-hamoa-ec-v1-0-54a0ac6944de@yahoo.com>
 <20261216-b4-asus-hamoa-ec-v1-2-54a0ac6944de@yahoo.com>
 <f13ada18-ddbb-4135-8dab-b1653004a7ba@oss.qualcomm.com>
 <e6e83126-47cd-4884-ab88-e5ded4c72d1d@yahoo.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <e6e83126-47cd-4884-ab88-e5ded4c72d1d@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b22865b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=PwCngG6mf6fvt25k:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=k95cKpEHDzzcfcEyQQgA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: oXJkPjWf_9XI53YEqNz9BCAO6VU80JGx
X-Proofpoint-GUID: oXJkPjWf_9XI53YEqNz9BCAO6VU80JGx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfXy2+0DjsX8/jP
 lvDTreGejwNr/FkTxz6WQ0lzEgcYHEAHSglMLcVnhKIPD66jInuy9SJXSsZENRu4J9w/O9zFWcZ
 Co3uMwHUab7fHdXFXDHF4cf9Gn1pYTI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfX/1iFZqNatv8d
 /x+fJFfDC2EQ1Hjf2GNzrr5d5IrEETAwao5jvVL34T725EIITD1DFpMGdzihiOLzk1BSrhNKRD6
 lkq9tvW6nNcnfBx+aL78BBIG36SqWiyiNZmxmuiLfgKMXl4kynyzeugXwTag662Cq2dnVft5eF5
 OYBW7eigD6Pk0E8U48Ft7gzJOmKKqVgJe8OieyEZ5i+7BKkrBc5KmfZOkPsK9P0HZxFliBCi1/b
 jqcJLPY1ponrh/4TGCxCD9DT2nD6EOJ7CqcbyiFzoE/oFzaJaHcgQxmcifzJRHN1Y5jpfS6UkW4
 +lSJfKRCB89tO4j3/D/zohVujrQ0oj00PdZMAoE0f31xOKhXXuE36S5ONWYEjkDdRvXOUkV2WGc
 Mcac8sLbYxkCHJhb7E9O3+xquLogdPSdTDNcpIcMyomXWyu+tRGflu1lt1rzD0LN6DTViUB9i4/
 oMVo7rAEyYqWen7hRIQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160050

On 12/16/26 1:33 PM, Alexandru Serdeliuc wrote:
> Hi Konrad,
> 
> Thanks, that part of the commit message is wrong, the temperature page
> is there with a different layout. This series only does the backlight
> as the temperature part is not ready for submission, so in v2 I will
> just say that 0x76 is missing.

Please try to do it all at once. Modifying bindings in the future
to accomodate that will be difficult.

Konrad
