Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140403;
	b=WZb9eBtCsb1h0JLxPmHZApx58rR7pcDkU4lBNjqYp7c96aIg5LFqushaO3RrFMBFRqDj
	 oL7ANRTwzrR53xNhxUNGJwutd81BN4AgFlsbglcjQkOyaIYBcNN/K2DiiZEptV04MOKYM
	 vV6zcNcMpAsbITRtci+EEvOg7PY3dQz0fbT1EfAlHmcNvWJ04VhAX36nLFlnnkEJTwNrv
	 WiA2cwQHeeypSLucnf8gOhsQLQD+7Aqnur8YD7fXnE5Ufp6u3LMgNqerO71FEWc08hzW4
	 9Tl1VYH4nqWwHwvDuOAmN2Nn/rFQVRvEACDeKBZDF6eXECBvPfxVxTawp7cYxX/upJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140403;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WES3T9fCOzAeFb+zNxwEhE9F9an3V00e9SymJ2V+aF8=;
	b=n2p8RYdKHtmbNVWIXCpMVFzx3rwfDUkO64soCLYGuhfGTM197RgJnc0mGI4dVs6gttXI
	 Cha47EO9qAZXcXuz8BRkmCM7zqCW0OF+Ac55PtvXpOUMmqZ2NaBfOn26B3wdegaYk1QfI
	 3j2I4INjvSU6yjbFms1Fd2RB+jfYyLa0MUyOVFK7cxzfXe0u9qn2sFXlqrNjjYRgTTsui
	 1elK3/3YaVB08UlQiRrMWpk0XB6en8JXtMggr5Z3D4586WRnV93W9XIILaicDebpsR1PP
	 y2rv0RjJUAINym6wGpchI2BEI8zX5b7TXr6m1aV84ThzneQt8uhmmcCadAz+bfdgusw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nSG8GHTf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YMuTnEnu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E66FF606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E66FF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nSG8GHTf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YMuTnEnu
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6wiq1451535
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:53:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WES3T9fCOzAeFb+zNxwEhE9F9an3V00e9SymJ2V+aF8=; b=nSG8GHTfR0h3TonB
	wRJi38X2+h3FhDL6x+X0BPUQBQNFY82LGn0QPpw0cp/iWttRiicVLOsFpBXwG6kK
	6YI6/aGWEPiXENJp2k9tdY8QXg8ocxYZCX1SkR92ETYnjoiOeYmh8HsEcsWlWfE7
	qcgdOrz28ZfDwAyjsuEVeQIkqew4oQYGTtvtq/tKHVqB8uBCO1P227f2lIR/DWPp
	yh4sxNEbQjYXBpkDnIuFHLquneCOOJLPgcSLKNwNb//CA/TQ6USvjdm9mZDPsMX+
	WdVg6MzcaQ0FoNY7TzWzyyfOi4bDov+V7wIgKHXV9+ltyBZwSwDWR0I4M8Hy3Nt4
	SYaudg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2t8t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:53:22 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5edc82ecc78so571555e0c.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140401; x=1796745201; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WES3T9fCOzAeFb+zNxwEhE9F9an3V00e9SymJ2V+aF8=;
        b=YMuTnEnuCJkYLOm0HRwR9s0j06jiifAhjPblMVB7znYHUM3S5Pb755OlZ9HhJS90UU
         f1vpQAmHsnN5+nF7v/9UdSQI5Kqr6fISP3F4xXPEP1AdpqI8m5LuF507aS/I0cxbnYg3
         dEpPB1PungJEVfNlUmh+IUZyrJYVTS37AjoZbYxaCgofk6IIFpNRtIut07vcL9SQoOqZ
         1fQ5VAHMwlLfhYIIBj2H6Kn/aUOS0Uppbyw4cIjh5uo9lrD6MgMXbD6Vf+JkbeGgRniu
         Uti/kpDSHfGDEBpZRhBYlbwMmKQbi9yix48JH/t7Cq2eLsQFYlsvVgBUKKzRyUvGK3+h
         JUzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140401; x=1796745201;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WES3T9fCOzAeFb+zNxwEhE9F9an3V00e9SymJ2V+aF8=;
        b=A+kZjyBBxJR0NWkUhWH/DfsajJD4fLUzzUUqvkb+RD42yT+mo297eKgFzCnePVnR8o
         kgIKOVMgdh58CR5quCiqaticr9CVZUIV4d75x8TerRdDOvGl+5w5eUwsKNa8oXQWU7xP
         9fn1+c06ME6K4ZtcqGo8qfRy4aZhNg+Um+7RSPEXvx9BRdrKUOwM5D22DQIYH5O+92JD
         LoNLTC6eg4IdrP5dprhBhj5cpuJcew3hXO05o7vcvbZY7h5Gl8PFw2rXYodCtu1e+pHL
         SM2xCYv8qNAUTDVHrW9f4+k9IOUZ86gLE+Eso/sJo+13S8arstd5zi8PQpAw/Rx/LuZ8
         4v1A==
X-Forwarded-Encrypted: i=1; AL+hErGZD9fMV1oXj9EYfYC4lvdwAMr+nIwBqxbbTWmaWbvxJSFEEaufpw6iEgoxHh1v75wloXX9p56WlI91@vger.kernel.org
X-Gm-Message-State: APuU4Z+KGtyWkuPLJqsZDiaArxk1+8Qi+SRPVmyeWb8SEKqTq+aC0NAG
	jOKPIwdLB3RoJ8o7IY+AnDjlPh1YYvIcOK0hN8VPTO4nwyCKnyHAaBC8F8c4lt7IPq1QOWRPrTT
	/bKc56w4+3Y1JyGbzISUCM/M7KfyoxB+TkbsY6EJ2YjEWtEAlUIWn9PmMEhAPdLqQ
X-Gm-Gg: AZFdTZdnLWnTwREy7XmwCIRkkzD48ThNIOSm89Qpe7Ymp9HBS2/x5Q/u8QlSTLE154u
	ZCB5IcuNh8gCww9NtA3aXuaKCSV+HmBp1+mJsogw+8uo/JianabkA/JdU1ZRQB7wSK8RkGWu4MC
	TncHFv+3px8m8XnISg1UVbDzuX7Hl3pP+4uJzaNfyC3ijO/HAck9SbHtwllnO0VUn2fXzUpHFil
	ORHmIpo+OHLfryeCgF4woabKODTnk/+uh3goRgGFZ5kyRGDRNrM3/YwpwkCQBdDx6x9gLO8hYfL
	F2t8095Oxa5o/gOBNEUyBSX9eJlSUcqxqteKCxWYsS0DPANq4QdbpJoN6gs53TyOY3SQina+jIW
	zO1Fq2xn98JqXRsCl94XOcaanA3m6C/wOLElzRzSwwxtey05fRMAVTRakhExfd4XC+W7Gjw==
X-Received: by 2002:a05:6122:c2c2:10b0:5ec:b706:37e0 with SMTP id 71dfb90a1353d-5ee8ae3e277mr27356744e0c.1.1796140401210;
        Tue, 01 Dec 2026 07:53:21 -0800 (PST)
X-Received: by 2002:a05:6122:c2c2:10b0:5ec:b706:37e0 with SMTP id 71dfb90a1353d-5ee8ae3e277mr27356708e0c.1.1796140400688;
        Tue, 01 Dec 2026 07:53:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm292047966b.26.2026.12.01.07.53.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:53:20 -0800 (PST)
Message-ID: <829615e0-78d9-4627-a5aa-e5b4ce481acc@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:53:17 +0100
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
Subject: Re: [PATCH 2/7] dt-bindings: pinctrl: qcom,ipq8074: drop nonexistent
 gpio70 from pins
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
 <20261201-pinctrl-qcom-pins-pattern-fixes-v1-2-4cc1a5c7ef72@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-2-4cc1a5c7ef72@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX5nfy8MeRXlVE
 XjztBxijrY/4tBcH8G6GHlUnn7d0G/igJdEP+BF0vHYoA+phib6jXvA6fPw+6BVEv+qZm7jqPd+
 vW6LGX84teoC994bZoQIp3LvXn4qzetaNKaxePedZ4NpVCMOFCTkfcpirYuo2dGxvZomTn9OrpV
 XEWHC2fTZhIEYIbXCqEUDmK9mR/HvGNsVrac0NdIYbbyrHkGcIyCOjx2FU7FZetEQ8jOGDue6MX
 CUvI/JrpGvy63japFRpROaqSzMgbSobqezBTFiv2Li839JY1JfBbt5zXJGUUWveVCiD1Du828Yl
 Yh22PjaVJUMzhG+xKDYxY4dEmSyStuGSZuAZYRjiccTdr2GZUN9HefReQIYg9vAQ6S0qW6eiABK
 Ktz4uJ+OxJ7eOlJYZs+kspoiAbw/GH5kRNe1WdxB35ws03pFDu9G6mEIZGXPR6x8yxOgW1yDnyS
 V6Y5SEr5bt7Nq+/f6PA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfXyzA0UjYhxEa9
 WayYGRyGZTj5s827BDwymLcfmkpVIgZPcZ+b75vCBFNPu77m4axJJz4K2ODBLfpMaOcFWVE5m+Q
 pCPxOmgJ9aROJ7hUBrlmyoTSRhrzt9s=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0eed72 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=WXqYKS8ebPc6jmLwtmEA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: fKEIE6NZUGyuXa8vBsLC3hx1OmXo-WQ7
X-Proofpoint-GUID: fKEIE6NZUGyuXa8vBsLC3hx1OmXo-WQ7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010063

On 12/1/26 4:47 PM, Bartosz Golaszewski wrote:
> The IPQ8074 TLMM has 70 GPIOs (0 to 69) but the pins pattern also accepts
> gpio70. Limit the pattern to gpio69.
> 
> Fixes: a4c54f830da8 ("dt-bindings: pinctrl: qcom,ipq8074: convert to dtschema")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
