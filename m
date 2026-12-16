Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429448;
	b=Lq+wbgX0ibcD67JtIeQMD5nfmvwNd0W0yoMe0q840CHW6/UJcDRQNFP0QCazHMpmZvSb
	 lGP84wUADdUIWRCBEXFiF+Ib3VIscVh5SR9RKK9XN9zkYjEvNBknviS2ua3vIqhxUd6m7
	 F4FdwDBTNruNcBLeBPEggZCOW42nRWX9P4/DHd41/2rwm/hm+icvxRTe8SyK7ILxeTlyu
	 4xZrQZFDrlQRtnzEKVpD3oHy+S4fUkOPiYGfgofOlSH+tQx2r9TYLtMSxj3VjC/S7su/1
	 2YIXGwl3wel5KC7czQAMjzK5LbcqJT7xBmA4KWAkcIbJC7K42rEP5//1DASoD/zM11A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429448;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yW3tXearAHvu5d5YXbJxDjpGZH9K8D9RINuLdtUmkiM=;
	b=UKBFYae5cD6pWDO5bzA3xS+Pd3dfcEuYY/ki3PKlCV9TtWGnH6tPWvY5uiqgbcP9OAq+
	 D/RRbDMXw3LxNosxzb6JJBQrZf8TMyN33tCSDnntz+yLwD3dzPZU4Fv2tH8ynrb1NS1yz
	 z1Xm41HpybUnJuv8ZXrt74j5Lb2gIkTa16xm2kAxmwta6cphnD87SliOGC0N8YL8bCW59
	 3HJ5Zn4e37bd+QiaZQJc1VMtApImGqKI9TDDsgOYR/iPeetBi9Y7J3BHpMO03In9PfDsp
	 2Wcx1DuMTbAqWUWfMZbu19I++CMW9B+lt6qsIn0r+9H4n7f7vduz/eDHUy6CfHWE9jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gYpJVOu0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="O/0qP9R4";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB6D606A326
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BB6D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gYpJVOu0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O/0qP9R4
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb6lG3380530
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:57:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yW3tXearAHvu5d5YXbJxDjpGZH9K8D9RINuLdtUmkiM=; b=gYpJVOu060srhc1n
	35SnPyWoPVuSKNFBmXlDkEUuC5LsSc0M+gf+SH6Hv9nI7TDnLU+vnM1h+sA5JWhX
	s1RIC1glWebVSkSle3ObszngwdJV/H+UkwejGm83//OSBd/qI9iHylRUi8/095mO
	CD0jucD7p0Qo7srMoahqfwA9l7MaJBoIkOXc8TeAKVpSdhiTG0GymVqKBP9f4TaK
	AYYxP4TZ7zc1nme/x8j+aTC+wDZQaE5vnQ8Yarrnzg4WS7P66LVC6yXleqGPQAZe
	hmL4urFXbda3/fEiH9SjOx1u57rGGLjfgLLEAtIv+arZ7M22J5SzxImA3R+SxehW
	AJhfeA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a9d5v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:57:26 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ece5baa1eso2871641cf.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:57:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797429446; x=1798034246; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yW3tXearAHvu5d5YXbJxDjpGZH9K8D9RINuLdtUmkiM=;
        b=O/0qP9R4vtPPcJnJbFi0SNO2X+zbM/K+zl0s4LBze8bRmHhV6cuMYEZRubXqR1mTRI
         Nl1uFyUEczifr2sEfk9vqij7ySRXQntUhRihugdHtSi6CEwjEbU0ekdlVF2auHWOKpNA
         yaWiPPRcmnQPVgvO4EUVgdojkrvbbQLvT+CD/rCLrfvJhTF1/grCKLLSQg+Sn0iHBKmQ
         gvBbxhfkBHD/VIa+WVkyD91SYkRgIspFJqQx2kVsi2uUUZ2fu9WfD+xARMeWNv0zRSZk
         aPUVAB08siwCzU8f63+q/PcEMXqINnWpwxqr4me/Kn2hX0zrqsve8LpuKmx9r0fPL1tJ
         94vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429446; x=1798034246;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yW3tXearAHvu5d5YXbJxDjpGZH9K8D9RINuLdtUmkiM=;
        b=0bqazHgltBBHa7Plt4/sSYRGnbkrp6Tzcz4svK/KQ7hTbWpZHEJ0oQbBiHoZEdFF3U
         1aL9Uu1U/J7oWabnzuMSxR6oNReEVR5Xx4ZI++dqHvx+LViI+fwmUbSKIYDDWiCBdwDd
         wx5bbHF62RP0muL9NDpTdbK50g2I1aIkvDVX52aatg4DCr1tuNmzvegpiOWBa60fhstU
         LuKKzseaswZvhxzcnHU4Ffvhsnmb9q89DTpcrqAtZY5Ac5fI39u0AqHd/tzoQUbHEdCv
         spuudFe0jhUhuemdzYnxKp8INbSfaS+eo3/O8ZiadwZ/sdyDHVmi0087uwXgwnl9qk5j
         grjw==
X-Forwarded-Encrypted: i=1; AL+hErH91d0RZwnaWB9baMBqKaDok91ESv9yobioWjWMOXcgCkIC0/BtOGBLFCaCoj8eEjj/s2/s82lPFifn@vger.kernel.org
X-Gm-Message-State: AB4q+uE0WZ0u34wIuyx2b7Ova6KnWCpApX56LCuZ18Da5HKn8HB/tL/W
	1t7jPq3/bXhTSsmcbhh8wB90TjN01/ZEMCwUBEhdSwvA4I+DlaOucidVmeHZu3cr8NFspUUpNlS
	cWeHIutEfKUZGymLPMhL8GDBzlai0vTgEx8G3T9H2cwd4oXqIv1TTUvwaUaQEV6OK
X-Gm-Gg: AZFdTZch6abXJHKvz5Iwwk7TnFxZbCS0i1ZgQdc8iQr3v7JBhTHbLVFRywzc5yxxdW0
	vfbnw37iEH1PypT8LsMM3eO8x6C7fQ5r7NQcgHkfCdQG+RUr/XfJJDWhEVupSIPNiYMEFGe0Q/r
	9jNVmtQYTa7UDaeuEEaUnBZNLBtNn7NsnE3R8p93oLtIm+EuefckoY8rWF5SfsYxGntN8hU7W2F
	PHY0aLNN9N49UNpCZEa+Mvr2xhT6lFt4LxIjlt9Ew/EOJ7vJ4JjOyMo8kBDrxvv7lA14XTnh6fR
	Y/oqwi/05IIQeDcycQMxPzlGP/c15vXgHJyXMnsQqY3otlLHG9hny0KPFaFLOile9fL/jk8KQIb
	IUPjGHuUB7+DukDOOTEMcjqARQfapNdHp4inIkmJzJtWe4n8nIeurj/e7jcJpLcv9I8EmkMQAbU
	0fa8rEpQ==
X-Received: by 2002:a05:622a:8d11:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5603dcf1f8amr50734271cf.1.1797429445609;
        Wed, 16 Dec 2026 05:57:25 -0800 (PST)
X-Received: by 2002:a05:622a:8d11:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5603dcf1f8amr50733821cf.1.1797429445051;
        Wed, 16 Dec 2026 05:57:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540400a5fsm1216573e87.41.2026.12.16.05.57.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:57:23 -0800 (PST)
Message-ID: <1a034dfd-a8bb-4b7c-b281-a313b325ce31@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:57:19 +0100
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
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: talos: Add Talos Lyra EVK board
To: Ruchira Revdekar <ruchira.revdekar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>,
        Akash Kumar <akakum@qti.qualcomm.com>,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>,
        Vishnu Saini <vishsain@qti.qualcomm.com>,
        Nirmesh Kumar Singh <nirmesh.singh@oss.qualcomm.com>
References: <20261125-talos-lyra-evk-v2-v4-0-73d768714a5a@oss.qualcomm.com>
 <20261125-talos-lyra-evk-v2-v4-3-73d768714a5a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125-talos-lyra-evk-v2-v4-3-73d768714a5a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b2298c6 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Jp08LuN-pfzWyRSQtiEA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: SXYFOqsGHXmp3FiwYQ7ftaaf7EnN0NnX
X-Proofpoint-GUID: SXYFOqsGHXmp3FiwYQ7ftaaf7EnN0NnX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX60pN0532aWZ9
 llzSeF50UwY8oZg+CUFkU9Q6HbU+A1Ldt1+97/aGvScqVaiwaow2IKu4VPrVgPikyPr8imeJ1rb
 py6HmVUKWjeNH/Il30vf9P6KoFuafQs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX8YbUC4hpcW+C
 YEvnxq2sPxTF1x+fulN6HB0n0DwE/7P/enY6yYP2pGzYJAZXOqHOwx7zBpfYhyrNNEkWdH/01l1
 Oztpvbie5kgUwwzvFPcmNhDtdO5rwbcob3wIXDW8zL56/UU/yjPR7rSyzbSKzph3cSw7r/RMUKN
 5FhUN9F51DjxXC2W4s7Xr3pYFKDgNJM5UE80UbiqsxzZwUgIq4uded1Ld8AKn94OCSBhQWcA8t6
 VnqLXrNZLUinBs6mvKpCkVm3aovgnH+Rg0aVwgF5K1IiStQLTdXAtAzxnZw6vlySqeIjQeGSHqj
 W/TDhuDqYyK+j+Zx4aTdBdFTmKIRVgzGRDNpt/Ad0MNxr1aa3ix6jUY7dROB8bMoIhM1JZ8LgQH
 0n9O0aBnHTbWRtehIAYcfLFH+bj1A1ju9QHDuTCop7y3rQnWemwf9qBYKUA8ofqiMzA831rl/wT
 vu6j2LuaoSmi1UckAqw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055

On 11/25/26 8:12 AM, Ruchira Revdekar wrote:
> From: Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>
> 
> Add the device tree for the Talos Lyra EVK platform which combines
> the Talos Lyra EVK SoM and Lyra carrier board.

[...]

> +&mdss_dp0_out {
> +	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000>;
> +	remote-endpoint = <&dp0_connector_in>;
> +};

No HBR3?

[...]

> +&tlmm {
> +	dp_hot_plug_det: dp-hot-plug-det-state {
> +		pins = "gpio104";
> +		function = "dp_hot";
> +		bias-disable;
> +	};

This belongs in the SoC dtsi (like for kodiak and 7180)

Konrad
