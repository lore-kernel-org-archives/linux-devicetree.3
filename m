Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428625;
	b=I8z9i05GogwF8FhDY/ybhNR4WbWl6CvnzDMZnCNYGIA+qmMc3GDAj26gCprgBIMU0Qo3
	 3lcWcTo6vGZXrYSTzdsmDJG9yvY5LamQhB+Y5Qp93wZUP2cNTmF9FB940FBoYMJO9LF0S
	 VQGZqZY02sX/qRnEPjAQRieuQ7N+PzJe8rLVOfnrQCqRle7pVB7fXb6I5NoS7p0fB/5kH
	 5lu+R42NkavxJJr2+MxNFoJe+yK2msKRF0WgQQWTXIWXvuH4iMmVBnBxKjEgWmkcp1CC+
	 utLwaFuKgigXoIMhqQROiQ0huH6ae+YsE9k9VtVnfK301EKgRiVB2ipTfUs3j5KarpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428625;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MWCEXKU47hWC6tPVzlZZJtxsne4x5Z4hHKBz+KuzX2I=;
	b=gMkKvYthM7gbmxCHWW4ZOj4iQTaZCs+MFVZ6UVtJJiQPijIpCN8g45JdnRjKRgEQqlhx
	 PORQ/oJUUcX6XvOlcLznu42WKHCU+sI0k3JhEtcWIVtMedqEkg2JilewiBQnpjuuGVPfa
	 ZEzTRSMidhkhd8uAxSezx6aUTfQH5IJ3on8O6TayrlKE2H7FgMUrAGe0AIzEd7l6jW3J0
	 m2laJouauZdLEFY3CoDo4ufYMFnlSBltsuynYDCSe90fnPjo8U8LVgCFzN/1YLva9Gmpp
	 /eJwo/g242Dx5P1nR4OBd+obiAlZ/kWlNIzl6x7bw/XIbUtfMvhvTYEWXSVozrCHDmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ctn2HQTb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HPzNx0ah;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E819606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E819606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ctn2HQTb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HPzNx0ah
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb3oj3380468
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:43:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MWCEXKU47hWC6tPVzlZZJtxsne4x5Z4hHKBz+KuzX2I=; b=Ctn2HQTbjvlUeBZt
	zrMgOZDfRG3VrQa04zdG4mrUlWxovaCnqCfnnemaB435No+ckNyw4v1wLYmXH12F
	FFWgMg85k/eRANjo+96rjlQrBVxmcc4n9D9sjwy5717DwGASfK1rkYBPC1Bi9Bwm
	ctW+UQfSmfRfjlGYDmcY/ResQSFdCUnHr/WLCcd/wz9flpC8rdrsozBrSCltWVUM
	p2nbcssCq+vubKJgI1DgUq68zO01nsFfSsdvhhlKdV6flLxyZLm1gxcY5YjtNggg
	4u/QJ2Rj8ao92l/SKGIznqmbteUH6XwTCphkydlHhsY4v+KbWh3ql1DkuRHME1Sx
	RYGbuw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a9bg5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:43:44 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0d0fe0851so3770125ad.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797428624; x=1798033424; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MWCEXKU47hWC6tPVzlZZJtxsne4x5Z4hHKBz+KuzX2I=;
        b=HPzNx0ahf8FMp60bEU6S7yYBvtQVllr0KVw/ckbfW9HDLHmhAcWSzT2FtGp9GGs2IX
         XG7gzzHihwj4WZwBIVyNw0S7ECorkSRUMkNUk6yHGMhxcQgttV+5SZunKTYV6mZX51Fg
         5UTcFyvIWoov18LxfQwGOpdwuNEgbc8J+xYG2N8szgCl3MKqPWFQEtYsdBtUcT2c7mOj
         UX9XP06mVvyYzdcF02PzvpZHJnSq/39XS4ylMT6E7b0GsyoZWpGlSm1ZGcpimJrmVydg
         QM40mJK5564Hy+9M8WJwfoXas3KNGAgI4hVeu6uclbxb7RUBYk8pnVuMIcEXhfPnIH0C
         XnBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428624; x=1798033424;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MWCEXKU47hWC6tPVzlZZJtxsne4x5Z4hHKBz+KuzX2I=;
        b=EJ3DJ16Heanyh44zjIhcZi4vAW6lbDJI2VuzUGTxZq82ERfuFyS46sGhZHv8cRcxPB
         NcusIR4EpzVEs8H5Z93QSmSBusiNPaLfvyRez5JcvF3uBhIf+7JWyVghaH0ZFfMmphca
         0lEtMMq0q46tYIAeQO7vJ4pbq2KvUDU7MLqWGNItNUQ21vdQhUFOKLm+1GliG2kkhpHt
         r6828nwxBenFuG9trKXArRHLWkCSGs3f8vQM4OjkieBFFlVTa6Z2E7n9O/zTxVNKypba
         5gvWhXnQgP5h+gHn9eSY+jVnh1/9HsLcOHnpI3qXj5c7yOfdmMMi6vIi+vyE3YJhdh/p
         XDtA==
X-Forwarded-Encrypted: i=1; AL+hErEd90Y3qk9qB2MnJGK6q/Q3tOvtpsh068Wk6M7/xOeE0zqryKx34JBYiPobibgY3SubXKNvvVjSxQl9@vger.kernel.org
X-Gm-Message-State: AB4q+uF+a46Qd3idZJGoOtzb/XfUk2m2lWRZ28m0u1taVOQvGEzVZE7H
	BBKyp8Ne5dxsHWL2BNkxnX1z8BVGL1gp+ZGry5x6e/YeKjnvOCuIkrPp0vpVhg7udbIx6ShasW6
	7PEjyjgZxFLn++p1EUu79uxd8mJaYeM3FzFC3ov0Z5rer0jikuK7dUtHlecHftqje
X-Gm-Gg: AZFdTZfKqWxl47/RqG4jk98zPD15F5nLWdSfrt1n4LP0p6GIOWFUfxhQmmM2G8bQ1wF
	eoreBR63vS6KI1MkEEqylDpEJ8xptJu2H62TXpjhm86XcZYb6L3eURF11VvIG9RKtrPxy1z4iew
	imxXfJSEI25FMS5+im1+dGcSvlPDJ1qeXSe+O/RUjRp+y1t4BwpIiqUyHy0YZWFbfEur0ThnpMT
	eepZcNnNMFy4rGO/bSC8AQfKDg+wJqsAOEdAcwagekjSvSamQ+1z2wGBxuLCvAMIeJtmFBmTXkp
	n4fX2ukuLRfT8xu/T1SKfaFW+3zMu0L1ldaNvSJ20JB2r1wZY6d+jDZOuamnFGFpseXQlNFV+SG
	6r//OCXmv9ZNraW9Kwh8yEDnH0lHz0xu4bAKEuIPIdTfhlkTQVCXyG+6v0FQu/Dtf6UUDzMBNvD
	MLD7WtIq93cPpiT9SDZN4g64QcrP7tj3E0/2UTu6cQnx1yKxwM1U71+2Gj5uKHlSsNLaIXMpUNz
	fw=
X-Received: by 2002:a17:903:2cf:b0:2dd:b95a:e1db with SMTP id d9443c01a7336-2f51f245806mr39749725ad.3.1797428623746;
        Wed, 16 Dec 2026 05:43:43 -0800 (PST)
X-Received: by 2002:a17:903:2cf:b0:2dd:b95a:e1db with SMTP id d9443c01a7336-2f51f245806mr39749175ad.3.1797428623247;
        Wed, 16 Dec 2026 05:43:43 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509ba4d97sm47623305ad.52.2026.12.16.05.43.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:43:42 -0800 (PST)
Message-ID: <40820567-6b02-4060-b161-e2017e5227c6@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:13:37 +0530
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
Subject: Re: [PATCH 4/7] arm64: dts: qcom: monaco: Move pinctrl states into
 monaco-embedded.dtsi
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
 <20261216-monaco-gearvm-dts-v1-4-39a5230075c0@oss.qualcomm.com>
 <34d91dae-214f-4937-baac-c64d2ad766cf@kernel.org>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <34d91dae-214f-4937-baac-c64d2ad766cf@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b229590 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=QCeKszHkVpQPmCEfrlQA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: Lh2VSwhLuOIDtRJtN5q1EtK-DCy5AGQ4
X-Proofpoint-GUID: Lh2VSwhLuOIDtRJtN5q1EtK-DCy5AGQ4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfXwKV3GtV2Thct
 EcM6HUslUUyi+qptfVejWYB0nMOlxXOEr8SRSwX+cF/xeOuRoEqOLlLWuqlSzT6e0JVrN/AuRY/
 o9ECMGIWEknTfV4kbqJ3qhKySBaCxtQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX8GwB7FtjyGkM
 lbGeByt08GQzWMgwUTr2cZ6vOH/OI+nlLcPAXUcsPDRp79U5GUzC1EqS5fAJ/dvRBj+0P4DuZYd
 QjMG+EwzKo3PLoXUhoI+Fm8qmOkhAn4ZZfJduwR0Gp00d0P5GPBvoYl7243Xgt448wOqm2aPvRl
 5u76tbcIN5E/3U5+mh5YZ67KdrXIW/vZJXIH2YiQlPmD5HfFb5aRmDNJcCuUwouG0zfFSPIVKzT
 NyRxhyqjVsHBq4K42Y+p+jZN7SxLfzr9+MGNSajYo2Wibm0djP3vz9tnUevAcjb++OlNAx8FEgw
 M4UkbAI+s8g+wUxBPO8yGZR82lXPiTR4GQYlZ0T2j7dEwQEXQMKKU0bZmbUvOfZNgnAeyeb0GI+
 0iiaG65QcyF7zJipqgVdBlLIsuqJiOLRDL31/uIdtxYsLD77F/CdOKr9HKmdjvSvZ6hvI+gSXj2
 yY18mioBOvDBzlpyshQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160054



On 12/16/2026 1:31 PM, Krzysztof Kozlowski wrote:
> On 16/12/2026 08:49, Ninad Naik wrote:
>> monaco.dtsi is going to be the base device tree shared by both Monaco
>> variants. Move the pinctrl states into monaco-embedded.dtsi, as only the
>> Embedded variant uses them.
> 
> Why? Explain reasons behind.
> 
The SA7255P DT has no pinctrl properties and no pin states at all, and
the LPASS pin controller is disabled there, so none of these pin states
is used on SA7255P. They are used only on QCS8300, by the QCS8300
boards, and by nodes whose pinctrl properties move to
monaco-embedded.dtsi in the next patch. I will explain this in the
commit message.

>>
>> No functional change.
>>
>> Co-developed-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
>> ---
>>  arch/arm64/boot/dts/qcom/monaco-embedded.dtsi | 990 ++++++++++++++++++++++++++
>>  arch/arm64/boot/dts/qcom/monaco.dtsi          | 986 -------------------------
>>  2 files changed, 990 insertions(+), 986 deletions(-)
> 
> 
> So you previous commit was complete no-op. Don't do such commits. The
> point is not to create as much as empty commits (non-functional) as
> possible.
> 
Ack, responded in this regards to 3/7.
> Use proper format patch arguments to detect the rename.
> 
Ack.

Thanks,
Ninad
> Best regards,
> Krzysztof

