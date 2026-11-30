Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036978;
	b=WumeeWPFUeZ/YACvb6IExkKHXeGEoNoCU99mNCYsWVDM6Mdh6vcX8mSdrMlOcp6NUMbG
	 7QgyqV70uc07ei6aHKFnVPUMe/L5FiPG6TW/TJw/pJ1j2KGc23fgP5oE0y/kQdqjfmqc7
	 GF76Pzj8QqqlUl4sHqTHZozEfswmtW0Z0BWYpEzsMJit6eIYKHZ8/tU+mm1DalhdVt1gZ
	 O1qjxUPvpa2n/roeN7r0Kns1raI+SwppfLRvnYm1TQfQkm9sMGRkvQsuDJkIlG7S51Eb8
	 KLsC8GN5pcb569I/+1T83sPm7lEYhPjSjMT5on1oPlr35hfwukPIAZBVtYTHiSckniA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036978;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=408NKKhNgrb0yBGuQ6vKRce3XTwq0yfBgT+apySdU40=;
	b=DFxG5VAK0IGnbgsVX0bNJoxJd/uJzSfymDw0SGRwLeTN8PTkGeE1e8qs8E92wuTlgG/t
	 vLg3Sbw556ByE/Py0HGTYS0Aw+oHdpls2wlN6fRZDwzGUUt7+ZKoYBU90S6TahkKzQ21L
	 V3ZvwyAAjJVI6PyqB/GsgEeYdGhDgJXpAo7yu3wjd0plCI+xkcHn8mEtGBO1W1UAEr9+5
	 1SNTnYqzHkr0VLlldXEAXfCN+sQbvjp4dvWvEZJlUzSKzhUN5eEArHc0D42xYqGuZNryS
	 QMlzTcneX8zHOpShGNtaPbYFVtYDTi/SlyH2e+s9+Nz9DNC7q6WLYd/UipdGP7adYNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzFpMcsB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hfo7uMPc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C66606A325
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89C66606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzFpMcsB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hfo7uMPc
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUA3ivv1431390
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:09:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	408NKKhNgrb0yBGuQ6vKRce3XTwq0yfBgT+apySdU40=; b=mzFpMcsBXDxtJtQI
	I7VlQ3JJlXRPqaZyyUdwvFpUVGoPIzzBOeno9MtChFTMRM7IFBN2v5j1F6Ym/uq/
	PBqBSPM5ldKb2cq3cLsYakBvxgecb2wfVIP8WCD86KrUTXQmnHwBm86QgZzoeSko
	WqCJiXD1LzFi8/lL7oZudh4yvizGJYYrQRU7oHWH86tFHL8daRU0b94zXw32aTaS
	V6Y4fBYNXUBO//dTwjP2LWbX0TZFsEkVyERITv5gGWhIkO6da4H9KnyFMSdFUR6g
	1qQNAPDlomJJCofSKlYx+wow5HwT38Tnh1KKbIb8ifbEdny7U2smOhIJIra1fVjb
	LNWXCQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dr897-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:09:37 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9493e89d4f9so1365214185a.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:09:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796036977; x=1796641777; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=408NKKhNgrb0yBGuQ6vKRce3XTwq0yfBgT+apySdU40=;
        b=hfo7uMPcs6gmokiXjneoiCv0Og9XzFRVb+WdFuPteln7rCZoEktKddAlpZOD3VlQkk
         JURrHQD0IdJ/Qh33CNMHxKHZCEZFt0OV2NsaHGdHiRetun+fv/dL9RDkL+YOdWR9Y6q1
         i6qGugG6/YrQQTpYeH+lhiDWKjHxqE54J5sagWGDtrepnenubbt+7wng4Dj6Ed44AtWI
         j+wbff76fuQqu5rr9iiAAZ+Kszukg+KZxhZujp03byuYjGbdagaYXlYKaug5y1ZPtuGA
         UtbcPUpngjxh83iz/5+2SMujWVZRvY5xDnxea7lZYiAgfsu/2lFs/9en84FG0XvEsOM9
         MN6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036977; x=1796641777;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=408NKKhNgrb0yBGuQ6vKRce3XTwq0yfBgT+apySdU40=;
        b=UdS3QbjjMXYdgdlA6RYo45pHrDJRlikWJ30OXf2Gc27JxAI8YNR0gs/6n6Mm8biVhG
         Z0HJR+YNVO+v2aC3VAcyAKT1T9sNRJIuqzcCnfdBySzR8wmjxJ6RQD0dOd+1yUiZJetq
         9imjonM/AHpIqb/0otSlJF5H6X9uEvnEHc3ubCyTweciolMx/uNmvLs7yQA7m+3LHXXq
         Dz2xYpN5D8E5rf2T8pDYbcBLlmzUOJYRwymbFtlDOmILtY7ys+JIkk4Pzona8vnaaQdr
         a3KFPdbtDDGU5s5EEcGOkOGAPb2jzH2nbzk6CEadiUguF8ZfPiZHaNxLYnTfCbp6QzP7
         AbXg==
X-Forwarded-Encrypted: i=1; AL+hErGRspCHAB5vvCFtiqM8ibMdlJEGVJjeBwEdrHtRzUhsi64DbKXo/ThLNa8fSrKDP+74jb4L/nH9FbOc@vger.kernel.org
X-Gm-Message-State: APuU4Z8bRuqxg1K5R4B2MSPQRemqa1jBG/Ejpmc/oSwEmjDkRqAKSYfj
	JFG1RXy7YAvSdiU6LeKN33T20+bXLDOUJkmMhq5mdxGUCN3VT7Xuo+0BhCF4/k1640cBAx68Jf2
	f6C6/nzPgIiS0mWELvQCX/46mJpc4vd6yoaA8Yv8U/6MiFkyTz2/E809k6EI1dWwU
X-Gm-Gg: AZFdTZeBwFklkz7zWuv5ck/QIV5rj0RWQpl1f626iWDB3xQtMkMc7dwOTQWD83ep+YN
	xMH07OrJbaJESex/5KBOWo43ublXECxX4tjrS0g+x2uGvUa1P2kxvTL2aRzaZTsZolRhibInn2G
	rANgHFa8CMrQ2B5+zzuRMYGV7sv9IoISUf4oYILsNs8KGXo/wIswGP6Nl461OZXEd+iqLqSMMhA
	/gCQC+o86Xh7AjdcDMyJcybfv5ZHeYc5znRsdZpEpdRdGQAgYyaH54Jw7dp7TNUKzMqVMuUP1br
	K6AhBozRXllw+kddS8qYIwj8GaPDeIvb2owEsCQU5KCAuCKsD/GgIGPvhxTQEsci01vUvCVlTni
	mjQ7T+S1CXSirxTHWCVB5tWxonsi9mw/HydVlwNXR0w0RNRtTBjj9FkFhO9zb9gM0uYsWgokMXC
	mLmQ==
X-Received: by 2002:a05:620a:a19c:10b0:949:bba7:5708 with SMTP id af79cd13be357-949bba7874bmr4219277785a.56.1796036976896;
        Mon, 30 Nov 2026 03:09:36 -0800 (PST)
X-Received: by 2002:a05:620a:a19c:10b0:949:bba7:5708 with SMTP id af79cd13be357-949bba7874bmr4219272285a.56.1796036976382;
        Mon, 30 Nov 2026 03:09:36 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm166201666b.26.2026.11.30.03.09.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:09:35 -0800 (PST)
Message-ID: <0a64002a-bf12-408f-bfc3-366e0fd182db@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:09:34 +0000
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
Subject: Re: [PATCH v2 01/24] ASoC: soc-core: always allocate default ch_maps
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261023171433.820092-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261122161437.5994-2-srinivas.kandagatla@oss.qualcomm.com>
 <87a4mrq6sv.wl-kuninori.morimoto.gx@renesas.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <87a4mrq6sv.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 4guOR2OGBsFrC1IHO-uYgKXzh9l-C6xa
X-Proofpoint-GUID: 4guOR2OGBsFrC1IHO-uYgKXzh9l-C6xa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfX+HTyvjEOE0S7
 +liOeflzWU28//qy1gR8EJFJJmUE5BUiWdoWBHsNkCqKw/sjQg2WCfvqGuA1NrdPhfZFAx3C8jQ
 yMI1qW2R/Kga1tAyFoFegIfnEw3TvJ5Y0f1TQ49BmKXtAlvxegno5s7vWp0ZvhCGmHAsdGiaepm
 ZJC363b5z2scWyXwSyW/6N0fWP1NIByz9dDuUC3q79/LR/HZn3Bxr24zElxj6SRqFBwPoA+5cfn
 ppqA78WJUDtT9YX1Y8NBItHjgVHh9sLS3CCymC6MxkEQIrxor+BwnB5479FD1GjxJgiCUBuoJ9F
 /y+eDV0G2Ge/J1blDdEsSDZxWyUnrTgXUZpdhlO/zvDmGNntfkQkCsrL64/P6lt5v1R9wY/Dmpx
 X5Eykj4Vo1f5QTiWlm5y3D4NcK3VgiWATIF1RZcRL64NFUzaCE/tcz/27zYFctSY5ZBxFhfMECF
 sKm/hooPXBrP4Cntg5Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfX0Nzb2dOjKGhD
 wnJ2vKIwiTzqMJv8cmVRQALuzDHmENj1vaY7ozQD5rSAYoQBvx6ZppbaonNRBzLe6XWD3fNxY5i
 6sqH5FLwDQAsVXVM4kfdh2d2OxpRDWI=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d5971 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=HGE-Ny2RMiq9GG7ijjMA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300044

On 11/30/26 4:31 AM, Kuninori Morimoto wrote:
> 
> Hi Srinivas
> 
>> The default ch_maps come from three file-scope static tables of twelve
>> entries each, and links wider than twelve DAIs are rejected up front.
>> The cap is arbitrary -- the tables encode "cpu = i" or "codec = i",
>> information soc-core can synthesize at bind time for any link width.
>>
>> Replace the static tables with a devm allocation on card->dev sized
>> to the link, and drop the MAX_DEFAULT_CH_MAP_SIZE check.
> 
> Hmm... do we need to alloc ch_maps for each links ?
> Except N:M connections, the pattern is same.
> We can share the same maps.
> 
Thanks Kuninori,

> Current size of MAX_DEFAULT_CH_MAP_SIZE (= 12 current) is no meaning,
We have two choices
1. to keep updating MAX_DEFAULT_CH_MAP_SIZE, in my case for 18 it will
increase .rodata by few bytes. I can get away with changing this for now.

2. looking at the users of this ch_maps from for_each_rtd_ch_maps, all
we need is an entry based on dai link num_cpus and num_codecs provided
by core if machine driver does not provide ch_maps. We can add small
helper to return these value for a given dai_link and avoid the table
and MAX_DEFAULT_CH_MAP_SIZE together. That is something that I can look
at if we prefer this option.


--srini

> just a temporary placement that I have thought enough size.
> If you need to have more size, please update it.
> 
> Thank you for your help !!
> 
> Best regards
> ---
> Kuninori Morimoto

