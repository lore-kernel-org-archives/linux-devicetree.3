Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506633;
	b=SE41FPubA5eDztSjRBCvcTZTG9GiIfCrwzsJ+pwlROXqtHew6b3KyNb4JFSR6Fdb2Izi
	 N4FWDUa3zhNEYvWImB3o7ROJFkNHKjrt7DbUp6ZtHHsZx0aWCJAfgRskdxmJ1SccyhHM1
	 MlBPseWFNDZ6UY+cx2C4l9WSqLU3LtXciJh35KTp+RpyOdnlRy0rmOzzQd4tQvGhjUcbG
	 ZfFEcfRyNg3BjfqlPT+UBTa/73Q8KXa5+Jw1zlil6rVheqgLBUvVtv3efHmgPBx6DtJ5o
	 L2vcavF1uB1sjGkPvWLbLD8XxaKW47MzqerKUr7BUbMuVdcpwBCTtw2DDKmbgkNG3Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506633;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W/hyxRg596UVC0OhGnfihtIHtRvbc2B7xR5L59rDwpk=;
	b=2EziAnvMmwagMZXXkttxly51vHSpv+POsPwc8fn0ucgngw/Oo3vHHk6r9gXXUmCChpLT
	 kK+Xyjyj1Cxo9+OA8kzSDlHTlG6v+Zl2rzccCRlOksmTGGPC7w/zVaGqki1aXYh5ja8hb
	 tz/yq/Gvqa1zzhg0IC34p4ctiO5QZEqjFgvVzszHqSbO5JrYMLrh/BlEic4cO7DxXKY+l
	 0ubrE+5z5vmhBGeUGCB1GLWqvEhcGBy/PlEeOfv29bGKb8SvmEpfU3prCDPVzDLkB2jue
	 lPDxlcV+rj5B/HEXpFF8EJF7lHc5lvTd2wa148iLNojTL2edE9RlqeA8HHBBHO8kqqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bl1ruNbd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SXrDCn58;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 891B9606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 891B9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bl1ruNbd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SXrDCn58
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBApJ0071755
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:23:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W/hyxRg596UVC0OhGnfihtIHtRvbc2B7xR5L59rDwpk=; b=Bl1ruNbdG0AnVrRu
	ydKkcl0oguvmedcw5OJ4U5SyBFodXkXfOkQSGut0xf5OKvTL9F6ghHJJ2LTqNnwV
	5Ly19qQzB2Dsg9jnLFp9DRga2uroczA9y1GsAO205sW07zCSY2CWk4SmoGRQLEaw
	nx8/+3X23j69uXBguDzJeAbdbCOYhVl8aZYOUxGXDYpadcQE5Z2N+2gomQD1hweG
	RBDVY2Pg2yDYMV2/OB+nbOn9ZoxHsblnCJZzzGoUttLof1j0rE513BNKUNIB09NQ
	ofX/bwI/O1g/ilrRsojeZXvlsz4x/BMMGjaGXURTI/q/H7NnZq35/dprfFHKzJ+D
	fU5/0A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s04e7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:23:51 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53657d237ddso1818051cf.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797506631; x=1798111431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W/hyxRg596UVC0OhGnfihtIHtRvbc2B7xR5L59rDwpk=;
        b=SXrDCn58tO8pY+1FzBLINgOqA3Svoa0i+/cUHpUUfp1CMIqQ5AyH/pT2P9RnnpwkK2
         M1sauVdrPR38fsEWxCPC/T+/j1Cvn1jv2oqUwwrX7TPQC8KiMBg3EDCAvAK1gIw2ohof
         6V1WubthnFDyhsay9N/RAvluI/+ScScfqd+WsarIjgsIxLVTcFK1AcFO2t5NXalT6z5p
         m5q1Y4uKvJe3NxLFmAz5JW24ygQQ3pSfbDv+YBpSMQOV4Brp5gj4UUHuBQbpw7TZSxTW
         718Qq1bD+0gxNT7S3bKwkdJsRVGsOT7MxMeZJJ058cNrCf9TwfQhZbAcLqnPws29AWzG
         100Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506631; x=1798111431;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W/hyxRg596UVC0OhGnfihtIHtRvbc2B7xR5L59rDwpk=;
        b=AlFT0Md0B4JSkcXiy4j0N+fmW6o90CAbl3BDQe4CvaF1sRxFW5Id8866uN+RHuCGUX
         R5IuXDM7FpaveJ1m6MVC5nLGltiZqs+RiDPs2PtxGCfqBHK99ZFSN+szhTS4ylgZyD0p
         wmW44tkfyqaHgZIEWWpdBXHyUTZA2IcAaK5bEWwSNkK+f+E3K5kGjuIBCMyeRIZed5XT
         DHTF7rZCJWq8+5E/+Vv8HLbEE3coFem8xtH/WqTRRKDYcJGwu5Y2UQpwIrrWLIdMVYQc
         BRU/xzBqNMNtQmHikfPkPFvu+wIwB0/0Gu/yxySRSgORkfqQqBD7mz+JW6bdGZzzChXz
         3H2A==
X-Forwarded-Encrypted: i=1; AL+hErHpybAc9+KDAz/N2LgVu5GGVnO8PBwcnJf5BD+jChT25b3cB0TVunktrKas2Xrqvq6Yf6Yljw/phSaY@vger.kernel.org
X-Gm-Message-State: AB4q+uHoVJcaf1nbt8Tjq5wUu36dvGsGyZY8GwT2Qq5OVIcrojhyEWeN
	iVqHFIz9boR2ER7UJSqHImM5NbQRMgGKGm5/CAQB8ysGQDnNeYvmYDs0z2Tz6HoNoKj1A+M2ePy
	eR+8bAmVfg/YO4WvQR+NwUtMjnJzc3A8k5+uPksqmLVSMhyvgjGCI1hHo7JLAFHOQAdaLdH0Q
X-Gm-Gg: AZFdTZfAf7YJoAXhN63HMei52VhmwiLuBHB2X5UJjQa0+RDGwKD4hvSR+74x95DFqSn
	bEI5Ab3MuRAQGn3/dOUbdA4oSjNNGd/mbXlBPuB1ziaX3HhTY9kWA9FVYQ5qn73krhapLWDJE04
	0Mnt6UGvKKWVBHuEii0hGWdrRmeTJue24mKFJfGCWVs9afKmZxGLQQc344RnGxZLsdCg8vqPGRK
	qGTX745A9AQTDmZbY+nyPCRZyrHfbshRW9to9Y0fN9HmBXsgJdqViIV6zr4Q8qY/k4/6WsAdL2J
	OXzGV5Uh9El7K44IjDfNxtvtXvYgdI0NiaTd+KzUS9LooSTdzw1YGfaQFGvwdYR2MAZCaCXTpoT
	zUdwrxBQIiHn/cxTE7hUS83Pq6BqFdgZDG1Khi9M7VgqQf9Yu1eUNdzuwVC03tAQo6Py4ewtWli
	KbO75lBQ==
X-Received: by 2002:a05:622a:8353:b0:560:4026:fa88 with SMTP id d75a77b69052e-5605086dab0mr23299961cf.2.1797506630759;
        Thu, 17 Dec 2026 03:23:50 -0800 (PST)
X-Received: by 2002:a05:622a:8353:b0:560:4026:fa88 with SMTP id d75a77b69052e-5605086dab0mr23299571cf.2.1797506630292;
        Thu, 17 Dec 2026 03:23:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56a5ba4d3csm35311966b.58.2026.12.17.03.23.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:23:49 -0800 (PST)
Message-ID: <2a26e789-b26a-499a-9eb2-fa8018e50514@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:23:47 +0100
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
Subject: Re: [PATCH v2 4/6] interconnect: qcom: add MSM8998 interconnect
 provider
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vladimir Kanishchev <grenudi@gmail.com>
References: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
 <20261217-msm8998-icc-v2-4-b1179274bd6c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-msm8998-icc-v2-4-b1179274bd6c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: jnATc8zwHaMj8vsKLbiiEWSkmxBKQMQ2
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b23c647 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=KKAkSRfTAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=to9PWu2TfOAR31G0D60A:9
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: jnATc8zwHaMj8vsKLbiiEWSkmxBKQMQ2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfX6nuWl4+VyryQ
 XHE6AtksQmfNY+yWFacYisjEitV0DoxQmYGIZrZacDEJeWzxQ2Oz1t3gokCqPsc5p9XbrHC3cvS
 A2nwu038MkZFoakVteAMFEvcRUdTlSqgNgli6XvmNtHO40koxNhaohJBHixLrBCgBWtctlnYLrT
 XT9IhuOfuE7cXS5Ax7KvIN7QvxVZyLDlayjYIMPhgKnQcsF/LicBlkTNisHhP7Lh2kJWxMj/zxX
 cxvp3hL/IafpVAQ8m0EVegrvTnQfVATABpMNEQGO0Bx9H/lBJJ1K8xpA203l8DYx6VpA6xSNa8b
 ykQzpOx5bxYSYEo2jsZFLMIqVFKilYpvFBD0DdUNvuzxHupNAz9izfyQE5Zeqb+YBUDWO4BKUD/
 8sf/4fv30Lct51kAF4oKZQTcPJuVVoaHjrzudCFFElcCV9467GgErIt/EpqCC1qovioNcDkYG8q
 fBclbLakCwq35HsdrQQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfX10aJnD8Ko7fU
 yIz+uitcr6BFrgzcBN81CCa4v3tc0EU66eLP5J6jPb8XHZXRBYkU1ZGSjZD6jXsGTBDgURlDZ2h
 9ZdZ44Bn1yJV+p/MlS1/+CNZFvDLZTI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170045

On 12/17/26 4:13 AM, Dmitry Baryshkov wrote:
> From: Konrad Dybcio <konrad.dybcio@linaro.org>
> 
> Add the complete MSM8998 SMD RPM interconnect topology, including all NoC
> providers, global graph IDs, local onecell binding IDs, QoS configuration,
> and RPM clock resources.
> 
> Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> [db: add the vendor bandwidth coefficients and the CPU route to PCIe]
> Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

LLM shows some grumpiness regarding regmap_config.max_register

Konrad
