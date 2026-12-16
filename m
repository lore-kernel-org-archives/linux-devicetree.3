Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424331;
	b=M1GSlY9OhioubJ48jccgC4PBdl6Pi5I7GYnZPrjSa/9lzJLYQ/akMFmKdP7npFQo91vj
	 Ijy5znSSPk5kcJYxr+nYuB0Ojj3/wxIWi2sA8yaEBy1fCDNdWy3PD7CLvukgnQnTx0rmf
	 MHJ8+fvWCLFk5HvDySiyDStLWQAtmpjeaAAf8618leIFGroHBYEN6hjiEC0yvd/MoG2Hv
	 gVGXYy9m/C7s18VZ3wLKbhpbtPE1Tduv9cmE+Fh5zk+BOi+KTrbXOD0vw3LLyGacBZblo
	 tWqwpNlORr/pohR7Aq7E90VkiCOBAAsGFbSe+milTTN1vXDDOhvzZNLFCziApH63Xlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424331;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CqPc7i++OGXXO4D0GyID9zQgBtVdhmSrFF/JcQV8ygU=;
	b=WZuRV6Cl5s36kPwO9Yl2w2Xrgv0JUmFO97gIqGPkhg0JDxtI2++fFqq8N0S7WW8La8SU
	 9xGrU+4Ge0vNfCRAUvOjhP8yiZCSJiLvTJfwXlOmEelek0VLS8zYGvWf8hKsTUL3Y8SRS
	 b2oIBSzht1eKd9D77basPZGOcj4+eR1cwh8FhomNJUJCxvYxoSNaTFQ/Zg4mgg5iFIH5R
	 TUpDO1dFf+08+PeRnq76IqczGseOPhmp9lOjRpx/AeYe7o1F/szZEVtTzyi9iTiwoa1Q+
	 QCDDhvLqM07z0aMZycJFE89quvTp8rubBAU/7E7FmgP2qpfTUSbEF+tJfpbMXwpDHnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JE6GYIT8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Tf/wAVc1";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB53D606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB53D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JE6GYIT8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tf/wAVc1
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb0R3102114
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:32:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CqPc7i++OGXXO4D0GyID9zQgBtVdhmSrFF/JcQV8ygU=; b=JE6GYIT8sdYR1Opl
	wpt4Ix7l50CQSykOcFzz7ABTZeqOVH7esw7d+Ji2S2Nt3HUckLef5xcwV4giNSVP
	xTqOAlr+13UYxDRS8VljDWjlATxIi3uz3pIaF8dJVJSDshdFffI9Lgh8+AXTeubE
	b9jzqCT4XLCt3HyQtHwVZaLsyKBqexlu0ufd3ieO8upEiv3/b+e1EdKLfGo8DtH4
	UZo9MeA1gUGGhSIiAWTtafBhiQ9Ve5khxOMV00DLjeeDJFBdDFrfjxIBcsuI0+s4
	ARYHnN7IsUklwNRG0bSfvySdq5sxrhjG6psa/SlmPA71mc8RA1/9CoIzXrNY/O/h
	Ray2Ow==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsrbx5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:32:09 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db10ddf63fso316945137.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:32:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797424329; x=1798029129; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CqPc7i++OGXXO4D0GyID9zQgBtVdhmSrFF/JcQV8ygU=;
        b=Tf/wAVc1Hp9H+aofda0xssU43ysgtVQLSHgdm9pBtBuFG+jV+8ciGLRJfNxUvnjg+e
         ExtXzZ3w8TBzlxTC1QfxwOmxkEyKCswIxVD7LMVzYYskyuW0uZoyX62wkaISXS71EVyW
         9ezdQuu3iwv0Ce6ImyyvpS9A0wCGeqZ8oQJaX+vA8QLmn5jaONKkGQoPUSR/pvv45yGM
         X2j2YCv5U6XxCYVpAXJTP1/tJEJ48obUm0fYdVwJT1TpxEIehw5GcbDsXZnnGC/KNqnq
         NbNDDJ+fEODUgffs2QQhB60rpVePu8jK7+TnbLEgHnMNu+gRQvTQZJxAKVBncFVXKdUr
         uPaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424329; x=1798029129;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CqPc7i++OGXXO4D0GyID9zQgBtVdhmSrFF/JcQV8ygU=;
        b=1/AuF0B3z1BpN4FAPyu/MKkSccOq6v/IZMYvoGcGIS5VsAIOgkPnFa+bkltCz34Aqp
         1LG3Fm4wJESAiWRwk7pL74sV2GPCD4inan+4LI2IqWQ4cyWQG4c9eImI2smV0Ih/PUx6
         XYzRnDjeMSL4m5mCH4nZlVEoCn+AlgYJ44W3qpJ3BznC+jUze2OJ6130G+E+/YLd+zbe
         E3+HArCsy4XUtiC4nzUGFmJMh9d50RSL3Uv/3tpZ6zaIN6zqH74w9dpHhruEwaWT87fC
         +7b4hvmSgDTTf9MbOKsBqZd4JP5aGpxwc+kteX9wWY6eVh2bzzoYX5NbaceOJZhYNalF
         pKCw==
X-Forwarded-Encrypted: i=1; AL+hErHKgO3THfxycCyOkASaBILVnyG0g+++9JGCARSoT1Gij+BDXvw/7QCNAzILeM40PpYoOspusTcCpvDb@vger.kernel.org
X-Gm-Message-State: AB4q+uGpmN/kej9AsVxjLLNK5KC/9hWgK0vDSB/MreQbnjBUvxt8tltI
	aXYT02g3B2S8E5EaWEcWSzgPI6kRJnTxZYtFHgfT/36ahq9J5tIVDrtifrEeGStyKCpdSL0+Xc0
	bCQMq9W/evkj7jETgOBZ8f5TVLkNva5udBnoDb9kUzyQ6+daFqF1pcbUpnroMV23X
X-Gm-Gg: AZFdTZcIvrCWquEs72r2xXlhCYgwH+5UqqRsB8C8orXhtUCbnzRwnnSoI8vNImcUtKW
	DT4noAI5qLOtFqq7rPgWmAQIHcMXW9P0ZGmhuoZ9rI0A9cpYHv3A0ccOfWFGsGbatpnVCpDZP0S
	iEdpibQ+4T5BakeDFXJ7uWG4ea3vubODMs+Fn4iad+5Tkjdu2pxbYhQw3OaNUFEF1HJzRYGGN0N
	l9gjb4FpGPCygwpF2Vd+gDglJ15HSopql6fZSPa3xY3LFWTfFzofj7PSBUXaplstZ8LrEaOxKzl
	JhZk/4R+j54PrbZqqhvububK2WX/gBWE0JnKI0B4yi4afqgvFWHttHSXRnZCBFvdKej5rCXmaW5
	oQifWbeYCkzt5FzaWYio+qs9bwvPFGhhJRX9O2xvKgDaYt27ClTB4f+LyYNsF4LhS/tnfu91LwD
	ZUn371hS1XuAEWofEPcFOrPUYJABRj4dozZyiaT47+
X-Received: by 2002:a05:6102:3c91:b0:7db:85fe:4435 with SMTP id ada2fe7eead31-7dbd2616943mr668539137.33.1797424328913;
        Wed, 16 Dec 2026 04:32:08 -0800 (PST)
X-Received: by 2002:a05:6102:3c91:b0:7db:85fe:4435 with SMTP id ada2fe7eead31-7dbd2616943mr668516137.33.1797424328412;
        Wed, 16 Dec 2026 04:32:08 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:b6e7:fb2:3099:32c? ([2a05:6e02:1041:c10:b6e7:fb2:3099:32c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm5215357f8f.41.2026.12.16.04.32.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:32:07 -0800 (PST)
Message-ID: <4a844159-3d2e-49be-a834-af210e955d7b@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:32:06 +0100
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
Subject: Re: [PATCH v6 1/3] dt-bindings: soc: qcom: Describe Qualcomm SPEL
 hardware
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Troels Vognbjerg <hekatombe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
 <20261215-qcom_spel_driver_upstream-v6-1-ba9d6842bd2c@oss.qualcomm.com>
 <eeb7dc40-d73b-4291-b635-032461832447@kernel.org>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <eeb7dc40-d73b-4291-b635-032461832447@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b2284c9 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=kDpRPQCD_wX7qpL5a7IA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: 7tcMb_wWDjQlI5LkCUVBEXAEYuHM8Iwe
X-Proofpoint-ORIG-GUID: 7tcMb_wWDjQlI5LkCUVBEXAEYuHM8Iwe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX0bHR1DREnIXE
 LUxdjRlV1uUG/M5FDXipvlp8FoJGoT90sTDXlM14Qlmvldqjau+h8CktE1PKNVyWHVwQUSDChep
 85zMa0Dj1RnWBTYDsZ4T24mAOaVwFm276EbDm6iiLo/RfOISikw1gt/VmUd5SIscdGsrfkkcIX2
 KrjEYK7iti2vKPMhnTLhID7RVKFoi3tp2lDx2SERPakXe3F+EzU8Qtj7eqd2XqHjBL2sD4UcCaa
 Z4yOjI/ojMxC7I4AvQdsjxjHsIRSRfNAoEvhdz2vSl4qTtYUycOM4jMTW0KRbb096X7J6GnnMIr
 JgUu07e1ElBiYkh2dQKqTrTFiIJqVlABnBNVfGJXcjzBl+M7HlPny3FdUG6U1EvwZNChPSX2Oym
 cRPLb3FS6GddpoyvktdCdEaud0gbszw6yvfwh3OxaPwjEJFCJsfhJlQ99ioFw+WIzDI/4R/qNCg
 9yFmtfLIv7Xi1tC8JXg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX4x92TASARSvJ
 SRu05CMgj4wBwnQHawxz2sSjLmJ/ztqlW7jFlsSonD88IqcirlE4a1ueW2Ks0SiPT6uaHQu2lMt
 SIOcdrLbTFYKmRb/U5EWSZ3Tm7eJ3iU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049


Hi Krzysztof,

On 12/16/26 08:43, Krzysztof Kozlowski wrote:
> On 15/12/2026 16:13, Manaf Meethalavalappu Pallikunhi wrote:
>> The Qualcomm SPEL (SoC Power and Electrical Limits) is a hardware block
>> that provides power monitoring and limiting capabilities for various
>> power domains in Qualcomm SoCs.
>>
>> SPEL enforces power consumption limits to prevent thermal overload,
>> maintain system stability, and comply with platform power budgets.
>> It provides:
>> - Hardware-enforced power capping with configurable power limits
>> - Time window controls for power averaging
>> - Energy counter monitoring for each power domain
>> - Automatic throttling when power limits are exceeded
>>
>> The hardware supports multiple power domains including system (SYS), SoC,
>> CPU clusters, GPU, memory, and peripheral subsystems, each with independent
>> energy monitoring. Configurable power limits are currently supported on the
>> SYS and SoC domains.
>>
>> Add a DeviceTree binding to describe the SPEL block on Qualcomm's SoC.
>>
>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
>> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>> Tested-by: Abel Vesa <abel.vesa@oss.qualcomm.com> # ThinkPad T14s Gen 7
>> Tested-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com> # Asus ZenBook A16
> 
> Drop both.
> 
> Please drop the tag, this did not happen.

make ARCH=arm64 -s -j 32 dtbs_check 
DT_SCHEMA_FILES=Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml

make dt_binding_check 
DT_SCHEMA_FILES=Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml

They are not applicable for the Tested-by ?


 > In the future, please add only> applicable tags. Otherwise share how 
this code was executed and tested
> on the actual hardware (make process, like building code, is obviously
> not testing).
