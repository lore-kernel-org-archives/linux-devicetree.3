Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204077;
	b=kZYNsVe+paa2CLXBBEuCCnRppENXJ3oHxKOXVODkjqthLGz7kOfT2xKz9PC393sPi2qL
	 Ot47uWFgTwo9FuQx2VbX7mBrk7IueZy14zZ8/U+ryXUwA+U3Ba5+lF81G/htUFvPL+ZWX
	 nYIORUcCeRqXNJLTnQYj/QmRBjQ5u6T/M1lweEhgHeV887MVzL5OCE9Z2wq8slf2VVYqQ
	 SypM3hw8omQakrgxUsPHZIcNW+HMUH2/lA/Fp7K3dwIF0RqPiNR6czNz2rpvpsHHy37bQ
	 uuFmYJIkB5Gq1T3AgwSTiV5OpvlJTbl885SwnswG8LMQhw8W6WPlhyuPHTRPAy+Z83Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204077;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qr+X/52t1WM+yE5bd05gdYpfUXwe5qkk5QA+G8BFnaE=;
	b=be7gwLqTlvG3tKpXdKMGy5tDeWZT6jSS/J7lGij/Sr3iw4lvC43dxVbfycRYm5ycaKRK
	 YBKUeC1evep1IgirR2ff3wWW1u2KaB8FCer0RH9+rQUEJ/JI//P8c0yvQ6OwkBWUVg1Oe
	 d741CmGAbZFsdYV2HmUN0OkLVYMONEyf+g+Bk2QFdeiXjZfukhJWLTT2PVmaOUpDInkno
	 AGxpnPAKbJJ0w1l7HeoKOXzstFYZCnZASQepKJn/oTDX+QMBoRqUnf5G4yalQqZaVY/y5
	 av9g5p9o2iqGahFH/y7vZyf8T/Y18hMKKgcdmPn+LEYr0MXEQAOZRM08bpzvxg/1ufA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q5nP60we;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fiZWDHdj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18085606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18085606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q5nP60we;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fiZWDHdj
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p81Q3684734
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 09:34:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qr+X/52t1WM+yE5bd05gdYpfUXwe5qkk5QA+G8BFnaE=; b=Q5nP60werEkvwwEA
	XsSSeCLW5YfxImAsiEnTkrgXKuNhsvC46HcibSeC/7o6lJ2uwAwX/LgPggG5sjlE
	vhOghI+TTNfQBKV8ndckdlEflhmhWEonpbIYXdYEy6U8GDj4/roJWF6xvngmRvjL
	cwVw2p7QM2W3fkLBk6ZuQ90LnTcpEbqWFk8f+Bg3GaH6rzO7k2W06yWfQszDu+Zk
	cXp343+ICNT+AxlLmjFwrunsp5YnFDvYP1ZkJ5ipX+ECiueS5mKAWrFzI1SABnLg
	ATkJm5Osx9oDJGqTO7dSjet05PTqm9qG+i2IzoYbjy26y3xUSZxHot9vduu4c9EL
	0msutg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1av5h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 09:34:35 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso27802111cf.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796204075; x=1796808875; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qr+X/52t1WM+yE5bd05gdYpfUXwe5qkk5QA+G8BFnaE=;
        b=fiZWDHdjn/wOR0UbyoXKR3TTRxlJ0EeJ8C+RhCKc0SbMKkmVl/RUkBKfOwuJ8ar5yA
         3cTd0euKynIwLidxA2tfViUMogucM0GUZhrEbBMTTNvV7uQWixVlOplq9LoxeE0BqnL4
         VIZYJYQzDXvo59PXFE3YDVTo1n0ot+Qhbdcu0/mExOlvgHaF9v0wiy3YDbXuqinF27zg
         RjNlTB801tWJmaFhf2j50hYtRsf7Ogwx6lIlMayGLOMyf/tMe18vBagvahJupoLovY6+
         OkEAFQsAji23FK+p8Czee2Vgqb6K+AYqf433vKKs4x9nCMExpIhzjphJ6y1KDwsc20F1
         PYoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204075; x=1796808875;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qr+X/52t1WM+yE5bd05gdYpfUXwe5qkk5QA+G8BFnaE=;
        b=fIyksW0NgCr6NK6a0WBXJ6zGalpGBqve3yPDS6Jasn2aw4VWMZw7suUwkRF50rX8YQ
         u5j13f0CTS6B1fMiOKlHbEymy3LpSmhTxSDfiXodHx3H0jpjYMdhVikcX5g4e/6S00Hu
         8oNCQfEl9mi/BHkgzsSXSjyMuJWs0l0BAtkalxptlzyXY02SeMYVK5h1s4PZuUGjlLh0
         RWhnGH7PDkEgaYm8Ko/Eu067RVcohzfaYwLXmUBU8f/b/skhzTrZmoo+ft/SBjWDEV66
         j0MJqbt/3FpLeGPbb5/i2uF2nTRF7MbXsTsXgUxFl+0c3Mjpj5y6FhF30TQVmdDU7tgc
         52sQ==
X-Forwarded-Encrypted: i=1; AL+hErEbQRdAvLDVPVmiOJGAAnUJyT+/ZzARYi1fxbb2uKBzw3hvGpjdy0HI7xJ8/9C98zjYYFUW3KEYTTnq@vger.kernel.org
X-Gm-Message-State: APuU4Z+GpQ4TTg1H8adjjTNX0PpMEVpEWrrgKp8dHAHgZ6Z42D/svl//
	ALvrqgcAUPABTpCi1WTP3gi2aHeBW+SX6ZOydAnFagOWfvuoKSSDL+/TxDU/kILUFqHnhB6xCfa
	rR+3q8THFdDCqOvHvMATt+tYnCY7UZBry66mhZYbixvbRmXMLVrGOGqz33LeYjEh8
X-Gm-Gg: AZFdTZdUU+E1GqZaYRXAnUalP1cjKRzupfFqsrBJPA7zcFSJKixGnttYpJ4tRj0ijmP
	yeeembH5q+9Eh3+NS9nO1fq4yMBti4GtHTWNBXrL9Wu+ktz34vzKxH2QXwPPgzEZCpvpWZQWEOL
	tu6+10CLxkxJzjAgU0rd0NBaq9RExfjG1ozAzH2CEckzOYHJTxtHFd1oN//B4RaWgMbYRYy1BiA
	7FaEVdtw5Uks012DpBVRQYT3boDliEf9TzjRNbK3CnW2ORS6wN3rKOFFbKfX1O+aiMK1qrvCpKp
	O92Yi5aWjATAFd5DT/dm9pb7M+Is5XE3cp3wvsDImnbOIl7UVNkBMH805UZsbQFnMgpo81H30RG
	hAJhGltfCQ5GaoIMdyYnEIUM5xO5UezOnYODIZ1LZhp/cXu/fB9fSmk8eq846Hjbo0e6mSw==
X-Received: by 2002:a05:6214:246e:b0:921:7c5a:5791 with SMTP id 6a1803df08f44-9217c5a5808mr588531406d6.1.1796204075253;
        Wed, 02 Dec 2026 01:34:35 -0800 (PST)
X-Received: by 2002:a05:6214:246e:b0:921:7c5a:5791 with SMTP id 6a1803df08f44-9217c5a5808mr588531016d6.1.1796204074849;
        Wed, 02 Dec 2026 01:34:34 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b03723bsm1310453766b.87.2026.12.02.01.34.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:34:34 -0800 (PST)
Message-ID: <e0269bab-47bb-4342-90b5-27c19e28eef7@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:34:31 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: monaco-arduino-monza: Disable ASPM L0s
 for switch DSP link
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261202-monza_aer_fix-v1-1-2d919e277a31@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-monza_aer_fix-v1-1-2d919e277a31@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 4bBaq4uNQ7fRcVc8m6impwuZ9atz9Zkj
X-Proofpoint-ORIG-GUID: 4bBaq4uNQ7fRcVc8m6impwuZ9atz9Zkj
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0fe62b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=fmVD6mvdgdatrdQPAe4A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfX8ECSZFteFPg9
 vjZREiXCBoiQAmAVaAdilOqy5vJQNy60U9vwRcc65FdAitOZsKenGRruiGhXtugjUColNX+WJ5R
 +d8xSwdDijECYkPnvhwPhm1rRdQMgMDeB9AEzTe8++8MxFlPh/8TxqApgqXiXw1dvC39MLD3m7o
 pa/FkzzWsxaO4S4Qtth3eR9bKDddQ1ts5z6loUdjtL5Lgz6LuolJ7Sy3BB7vtcuaCfph7yqElYq
 4fTSQcxz58vKJ99IygmQJr5q7WDohkDllS/r2pHImwEo3T7JxEMmH6EDIBv7WQMS4fetWrodNO/
 wPX6fPIjsVDCfs5hhfZzldU5abF+3RlM9BSP8kI5gY+TqT5xQTgLsJWqFVz3h8HWHcW6hi33Tby
 fOk4sqazZ5B5eZ3VNVoveUMWU2Kd6g392E+VvPcFi+2bH5kfLzjVZV9gXrO5a3PqGpeclyZr3JS
 sKkO116xaIucsupyYfw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfX4tj3rHNV+woX
 kxU6D+vLyppos/AuMPMkmmxo73WdwZt6wqFqAHG3YWQSC6UdP64CGMFg8wONklN2lSMSEavXebx
 QEFKUFiUsTr1Tl+c89YCBmtI6WLLr94=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020037

On 12/2/26 7:57 AM, Krishna Chaitanya Chundru wrote:
> The link between the PCIe switch downstream port and the USB controller
> behind it reports a large number of correctable AER errors when ASPM L0s
> is enabled. With L0s disabled on this link, no errors are seen.
> 
> Add the aspm-no-l0s property to the switch downstream port node so that
> the PCI core doesn't enable L0s for this link.
> 
> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
> index 940a03732eef..611e3c226d83 100644
> --- a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
> +++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
> @@ -549,6 +549,9 @@ pcie@2,0 {
>  			ranges;
>  			reg = <0x021000 0x00 0x00 0x00 0x00>;
>  
> +			/* L0s on the switch DSP <-> USB link causes AERs */
> +			aspm-no-l0s;

Is this related?

https://lore.kernel.org/linux-arm-msm/20261112-ik_disable_aspm-v1-1-f43d8ca7703b@oss.qualcomm.com/

(please also see my reply there)

Konrad
