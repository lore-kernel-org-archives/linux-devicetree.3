Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851345;
	b=P89pIUzU5J8MUKhNyuC5tNUo5rQbLy34yP8u+MoXeIycqN1V9fVU0eonkr/VIfPac/CT
	 tchxXWKnXaBPUdWRHhQxHbG3TBY4a+vdNgJzTotop5EsT8TGEVy7oDaZSTU5GRCiTiouo
	 NvTjVBa7k7nzGMvKZSZjoY26ZTnMTXn88JQZ2JQxAyYZJ5q17jquZBIOkeWzdOZPbpSet
	 VpHvNcjVPWfMiVWaPLUwjBoZihLycNfPswBxXddbAOzoI+FZ3p9ANZJVO4MHTCsi7oyye
	 qBAXuJpoKskhgC7SdLDsHo7g8COTWIA7kALPm0ZitaV38z73H2IYDeogkcBGFJtOT3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851345;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6PMIka8UrQc2xDZaGRUspPMWTLnfN8JUnjqPMJZ7syY=;
	b=ow1zZ2yTEMpQUM8hBJ+uibdKzl4UCWbfO6mRi+e3ykkVOBiuQiNbS1iXB9N+PzRnLxFo
	 reCdyGZomV/QMXTi3A03vhmmfycz7ArsztdQiluzXUCTBF09x//V7dySnaIebfseo3hTN
	 dk6wekBUgoFDQ6T9lhW7jT9p+BikrwNyNxRjAGeZ8SWX1S12VH37EIkmeBOCEiTZIYSOn
	 xHdD2e2f2y8zukFfTcObHl1FtSZNi/dhtyrRbxMQXUZuhWDm12LKviujhFv7Mz/QjZ2JN
	 x/3VrU59yr87cfKVeCKd/2X+43aHyzdMMRv+hL9ZaXRyvVC+zBqaFNxDujNZtuImw3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dHo+AEjK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gmFcNmeT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBD8606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 11:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DBD8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dHo+AEjK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gmFcNmeT
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLAlBWC246453
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 11:09:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6PMIka8UrQc2xDZaGRUspPMWTLnfN8JUnjqPMJZ7syY=; b=dHo+AEjKYst8pc+P
	w55P0niDBQHHxfFBOHV0GwLJ69lfzHTGXgkeC3yvwuHcbHrz1tjey9ltbgJdLC4t
	5d+kLGNQ7PA8I6f6RBnSqLK2aqA2a5qdLEMc43rHbirVmKJfc5RkEMJY6MA6lYVf
	y7B0oP0NwJb1Pc8SJsCGu82uv8Bi6CV3ZKrnTpLK8RmX6BgozGFApsZm7JwIrvxs
	AvjRC30kPczp7P3apWivcg2b2TyDMBJwVpkcze8OR3tZpt3jotWjPZ5pid2p2FAu
	KHeXGjgmRLblHcAtbqlLG1PXPh1bPS5G5JOFhEQeqLNpbPZ8oVYjE3XkS48hvmuT
	Yt1jdA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu02pd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 11:09:03 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e8dbc494bso123384885a.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 03:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797851343; x=1798456143; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6PMIka8UrQc2xDZaGRUspPMWTLnfN8JUnjqPMJZ7syY=;
        b=gmFcNmeTE/42Ov0Mc7tV7pfGIp13huGq4bbu0Bpg42wtxtQ4Y7vMJs4uI1pnDg6hGw
         EFv0O4I7EDjdZlprFJ60Witk98omk3R0ktJbDyDvGM+d2y8IWRVwAztL6AhwFex7ii0h
         gUo1X78SSzLn0a50ib8YVlgNZyMgTyMVvLPn9jhMhq0xYbeqLX+XzexFsK88OuVIcoHS
         BpgTXs6K+2Uy/uFjHvjhsILgAjF2KYb/c5ugJrk5wF2iKbE1/ISa3o5XHq6PLVuA1tZW
         EEOUxdvFSI9UNC3pbvJx88v3dY9QT0Yge63qGhijvAatcb6xNbI3ThCxa6YQVsjZF2rO
         fLLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851343; x=1798456143;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6PMIka8UrQc2xDZaGRUspPMWTLnfN8JUnjqPMJZ7syY=;
        b=UXGgC99XCwsX5tDgV2q7P6KPDw47LqS7iNTh0jzn7iKE36ueSAlLPMsQog9vvozZH0
         tckBNVqxzqvVec1fzJXnnh+/O7AaDx4Pffz0CHcLJyJWYeQucdQUBLDMWMnfOvkgBB++
         eac9BAvYkFTsL6iFkjAEGbpnnlBxHuir9qu3+0gKhVRA6eadpxCJLCnu+g++25ldYvif
         Wr9/R4aC67JStLOJrAhDpwjVUgkaDPUUg3KZtr3mZchJGftvQI5d/rSEmvzYh8/zT1TZ
         Mj1YsFDF1dwMrD7XAPPpCRfO3xmAay210OT1SfQzH+5KUg51Z6iou3ftM9ZIH8pOtQPM
         O2Hw==
X-Forwarded-Encrypted: i=1; AL+hErF2oHfsVXtMXAVHpYja8iOmw1shhicLWIkQid2JUdP2wuw6uAH/miQQ/gmsW2SnX6dkfjC/iazDsTTR@vger.kernel.org
X-Gm-Message-State: AB4q+uGELuNjVBisrxTsKwYAzm3bL8UftRlJT0udsfc+VgbAf3sIZTHr
	vvHZqMucrP00LYgtX/heDPhYzRUEfOGvSPRKkZRtHvK/2kK88lfmjIe2j4/Tp1LbM1NtkaIXBZU
	Y2xOGdAyTJkckdb5icCQQdge1y/eRlCQC2xCTb2hoT+aeEwYPqeHGh9gY1uA2cy6jAlYWBlDv
X-Gm-Gg: AZFdTZezHfT3EXmmYo1t74uPvLEZbdARDhlv5Q3MrN0o9gFjxsrHSPTC87APnFXVmBs
	Nh5ASduI1xvQfOW1aj4A/tqBXs8cw82YOsB/GjtJHN96fhDAvZynWTFMmBaziEq0syGcVjX6vem
	Pj78qB+EqAQjWKG5vF5ZpsP7CELFaW7Q9ZQBRxb2pvVXHqKDzq1+1kOZ4/FLHucd3Eka8FwSv8m
	6997BphrwmwBdM5OUxqwr4tIxuyMVbsGrimC/YnjPWL/3Q5e+TrGA+qs8QY9PzvVvS/Od14xR+X
	H/mwmT8zFnJ+togHBCu1xQ0irkwZsrn4ViDPGoVqqBueCScsPTHzhGEdi3RPvYO6HmDhF4nDoMh
	F28pxRV8JStnwS3NGamxG9hZegaEqZkzB8b7jKUPBFjslb6HPabjR/99eEqOxMPJBp5ufA7yrwN
	tu2xd+mg==
X-Received: by 2002:a05:622a:2606:b0:560:7707:e7fd with SMTP id d75a77b69052e-5607707e8c9mr96140881cf.1.1797851342722;
        Mon, 21 Dec 2026 03:09:02 -0800 (PST)
X-Received: by 2002:a05:622a:2606:b0:560:7707:e7fd with SMTP id d75a77b69052e-5607707e8c9mr96140421cf.1.1797851342238;
        Mon, 21 Dec 2026 03:09:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33b6sm164818066b.46.2026.12.21.03.08.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:09:01 -0800 (PST)
Message-ID: <5e7407ee-c6ae-455e-8d11-507c29b7b31d@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:08:56 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm6125: Add cluster idle states
To: Majid Hajiheidari <majidhhdri@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?=
 <barnabas.czeman@mainlining.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261217161628.18833-1-majidhhdri@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217161628.18833-1-majidhhdri@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX42iDPaBCLBz6
 GR1MiyOf3V+H9lk8M6b+SOgWrLglR6tdk4g4mmsGkqjyIKjCodZP2ZuFM8niCPv8fU+oF4h1tal
 G84OkT5hnUrJpKhHnSiEnhIZJwuQvxiWinqE9gxrQDwHsQtOQ0MWBZ0ClUC2gBU2CU7an55dHLE
 uuwVH7o3j7Y3cTWqbec0Oemu4UmyySEwJB99UyGoUYvTZSGevxQ0EnGrQeQXEJVHLB/0QtqG2Kz
 U7Q4ha7L4rVovDk2UjDTEpUpdMt/M50WmnMfmcCS3WC9aVl5M3ik6orzHIriAF5f4qdz9cvpXRs
 w+i5PtIFU8FxQlBgtWqoSTIqqlZ3c6OdZIJAss0TjNdyCYECNU8ooiuT7cWsrSmgYf1XhHTLFZJ
 m5ug6hf+Nsd1vE4kWv94ssIztjVbik2rGLYRekniCYfrmH+peaVJGJcTe9EiOqjt62HAu0FDTZR
 OsW2oKJs1U5G4+gF8ZA==
X-Proofpoint-ORIG-GUID: P9RJal9MIJMMXpH4TfhBsFMcdsjEaanQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX047FbZaNiy86
 l5rRhMBgo8mbYaT7lji/WRK/b7DV7cH0p02wxxPJFCWZsv9veRJr3szFVKac/8QHHYdAchXo6p1
 vdgZ+/VqUQy7T9iIPhn5lZOs2ac0gSw=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b2908cf cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=R9IUsA5V4peNe__WlN8A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: P9RJal9MIJMMXpH4TfhBsFMcdsjEaanQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210029

On 12/17/26 5:16 PM, Majid Hajiheidari wrote:
> Switch SM6125 CPUs to hierarchical PSCI power domains so the last active
> CPU in each cluster can request L2 GDHS or L2 power collapse in OSI mode.
> 
> Downstream trinket-pm.dtsi specifies CPU mode 3, cluster mode 2 for L2
> GDHS, and cluster mode 4 for L2 power collapse. With the cluster mode
> shifted by four bits and affinity level 1, these give PSCI suspend
> parameters 0x41000023 and 0x41000043 (matching agatti.dtsi for L2 power
> collapse). Latency and min-residency values come from trinket-pm.dtsi
> (matching sm6115.dtsi).

SM6115 and agatti are an unrelated and misguiding mention,
they're different SoCs.

> System power collapse (0x42000343) is left out for now, as it requires
> RPM notification through MPM, which is not yet described for SM6125.
> 
> Tested on a Xiaomi Mi A3 (laurel-sprout) running a 7.3.3-based kernel:
> PSCI initializes the CPU PM domains in OSI mode, and pm_genpd idle_states
> confirms usage and residency counters incrementing for both states on
> both clusters.

This is theoretically good, but it's implicit that you tested this
unless you said otherwise and it doesn't help that you tested on a
kernel that's much older than linux-next (which is now tracking
what will be v7.5)

Konrad
