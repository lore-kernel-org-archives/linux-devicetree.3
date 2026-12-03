Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306688;
	b=nj879ftgUPHNSr910TlrrEedExXlBblTGNRs+tuUG8Kj2p86PPuTjqRHznnD//aWS2rV
	 GdDgyCzcsUkXUJm466VMHTfwb9ZstOZAaLPKB/arGuJ/wcX808f4tcOTFNjf+Dm/aaE4D
	 KBJU+TIlV6nqXOm9M/tDj7F14AudhQppglG47cRq/EjYtsk205wehlb/5i3sy/DaUyNnA
	 J5oRDEBF5VUkxjMMxqlcgHSMlmQOdeZNUuVPAiQOZssQLzOTR/jFHkdmonCcW2yySUni5
	 CpsJvWazyV9AqMYJDIjrnkJk93uaKUyDyiWu1ubwLb0JgyE1BpWb/wF7PpVPgGoxBmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306688;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ypskqcfJODTeO45JUDy54za0XnW0vnZM9pfZYRNAoKc=;
	b=TffrYOI1wGRPbJcouRWhCE9H86bavklj65p4hZ79GsK0aO+2Shc6K69J63Uq1qGPfL3D
	 r3wLHVC3DeeiaZSurKy3wUnLV233hJnutQf1azZUVVLvvDw/5RUqScMtjSye8HWbewTOh
	 J8kQgYZjnQ/7u5fBihcF1Y6b3QETgGpr2kC83bBEs2eaXiq4yzhV7cP/KSgxHEEx18a12
	 K+6oIRQwxtuKx3e3tVk1f/2v0bTLOlTzISC4Q6OzIKwjvkuvdK3djvYwAjNNpFrx0KmsH
	 wm4RFUSRUVS268uzWh2QPb36zSLxGclIo0/X/+5FkFnZK3Sf1YQoxnaECX8VgZBeIfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lRt9F02t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IG4vBCXf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3BA5606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 14:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3BA5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lRt9F02t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IG4vBCXf
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Dm5aK258050
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 14:04:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ypskqcfJODTeO45JUDy54za0XnW0vnZM9pfZYRNAoKc=; b=lRt9F02tspI+C6fg
	j7/ZYCo683rXv84jWKELTxUz6OVUHs0WCpVMZttMVklMvZNbbDR+5Kxz4U4JPOpI
	ow36UKrQ1uz1DA0YbIxXjHZNFgDn/lNXdLPyg5C7OmJvR4dacsf1Rpe+USntwplE
	0+Gy+FU3rV6H4sCbjUHAENgflky3A+mzWDs8FRH6LTBjmhkfirKSgEVtV+8k5M97
	Eg3tkVesUSzsFaz7SxJmJswBomQ1WD9e9YHS0twTP5UbQ8e3gE8SSbfCPZD9USsv
	H3TRoFzRKevPDeVZUbAgujuZN9krBjQ3l402FCz6JBibhcTPHg8o9UW54yXiTCwm
	ExyvJg==
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395hv5f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 14:04:47 +0000 (GMT)
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-573397e421bso2326180b6e.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 06:04:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796306686; x=1796911486; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ypskqcfJODTeO45JUDy54za0XnW0vnZM9pfZYRNAoKc=;
        b=IG4vBCXfFeHij/DNJlJXhyP4NRmG0EMfsxOv7lVV2s67BihlCPQB22gfriiTBkftgE
         NYm+XFfm8EBsrET9/akFn3YA/Hzz60TXkKTbQ85ItG5xH4fub3g3m8MxyHSB8l/YxikT
         15cxgFZ0q6UzmGEP73VchHVcBqOAgAhJtfQcajH/s057UvQZN+MPb+V8Z9YiCDrOsxKD
         mfo4PS8fvi5dV/yJTbJwvk5iogkvxuDp+3nXtszX4oZUQqkjUMkNY+RI3BGuWKfbNCTN
         sfmJOq4YrKUFfkC/RQSWrQsvog7gzR+VUytaZiOxk3exzZMT5Ynaga9llxtw6QDABJzO
         of6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306686; x=1796911486;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ypskqcfJODTeO45JUDy54za0XnW0vnZM9pfZYRNAoKc=;
        b=Jz4nckfcdb2zsFbIy1gigTWpwamQEfQ+pzNmhXG/1UVnRsbp7GBo9IaJOp+SZNC71c
         aaAa5LUt3BEr+7wZ6aMJNyZBqJrytAXL1JziGwfDK12Sca8cKDSrUw346YYx3da1HSdl
         PalxX9Yy7fMEgmhE64l8ZI5AY6lFKc92MZikw6HHQauai8e01eYDSpRP/FRFVBN0evd3
         CM1r/RdfUy9oXYMx0XUW3+5FiBLdtkcNtam25vBksf1VhCwlHCEJd+S0YUWfJhDa3uHh
         zPQAfFl+bP2n8CjZKKbV75sGi7V5AJTIof5nnPz6FCQVMWbg4Qqa755v1aPKAYs+yh77
         dXhw==
X-Forwarded-Encrypted: i=1; AL+hErGnkn7Uxzjq9YFxaK90kJYNsqQC86dnCH18fO4tMYjCINccfG5OysxPhiDKZqISA+ESmOuVo+bTlC4K@vger.kernel.org
X-Gm-Message-State: APuU4Z9ACN+3+dNIHEgQnVb6R5VHd+LA94EFbsowS2hda2loeUKBaSiS
	/awhaGgf2kmJfJ4Trhw2j9z2ka1j+v4ooJB+S5WlFxdQUYpflD6nfEE8OEnkzCW+Z7pe58CKl6f
	ZQUytlG71F2dvDg+6TpNVmAOKG92q9LSoOnOdgqCcI+PJbz1Ybu7otKzYnlLShH5f
X-Gm-Gg: AZFdTZcAA2Pp1UlROLPKLqp/1tJ0u+ddhmp5IPMOb2GTKqRxbP40jwIk1eA+CFfAN8/
	B4DzwS+tWUsLOWZt3/MxAIk4SKk44IeJMPSrB/A0dKWnwydF50Sc7OY6fdVBHJuphtHaD8sBt/7
	bKBJRruEN15Zjxk6GflNBXlkZU5JAtkC3u3A1cHxETI3Uhx8ljgZX2LU8H2rRaRxtrxLLgYeqAB
	e3IcKagKONW5Ix4wjD8aDJGCk4flZGhzJrMZBY4gexYEb+f9FhFkyF90BUdI0A3uAPXTEwEWZ17
	6dQLJp9cVQiTR6ataah925H7p/eh/TEAps66LmBPAqVz+2VpOluFetGqaB5fpFI+F0A1+mEPGNT
	KhkQj0N9G+QxATI8EgSQE7X2uqPj0Haf9nhe8mcfM1G8BbT0mpVhgzZ7rp52wi+EC8z+frA==
X-Received: by 2002:a05:6808:1523:b0:572:221b:221b with SMTP id 5614622812f47-57f0d458040mr2279498b6e.5.1796306686317;
        Thu, 03 Dec 2026 06:04:46 -0800 (PST)
X-Received: by 2002:a05:6808:1523:b0:572:221b:221b with SMTP id 5614622812f47-57f0d458040mr2279444b6e.5.1796306685888;
        Thu, 03 Dec 2026 06:04:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c35052142esm3490623e87.46.2026.12.03.06.04.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:04:44 -0800 (PST)
Message-ID: <b037ab92-0446-40ff-872f-ab73e82232c1@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:04:42 +0100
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
Subject: Re: [PATCH v9 08/11] arm64: dts: qcom: ipq5210: Enable the PWM block
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com>
 <20261112-08-dts-v9-8-c34de4f78fbb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-08-dts-v9-8-c34de4f78fbb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b1176ff cx=c_pps
 a=AKZTfHrQPB8q3CcvmcIuDA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=kZuahOAhE0Mm-EGJNqAA:9 a=QEXdDO2ut3YA:10
 a=pF_qn-MSjDawc0seGVz6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX7IDoUHgAEBcj
 vyxckKHqWVrTLVVahdW8mNfkOOeB19EFZCQlXZWfe000ZGYDQJA5R6Ogu0HZgb9rowibaIIvXcs
 iwva2Hz9lSK0YuGMKWYjvVin0S2I8LmvGQWjtMbbjkrkC61P1lazZ+QIGJ/hCKBEEuyQhJe0Yx/
 ZmTiX9B6MBLDpR4PdhmaVpAp5rqhqsdOkSFlF3LTLiQXO/fISy7qqMgNihHhx4pT9+b0CyLIXE1
 MbKLw7t/HkASck1z93MKGA+VgqxUD5h/U2l2/L+hZH+vwFDNTugD7wFhCa0hp2M3mt9zrBpyw0n
 pFun1xL1K2ySedNfhG84oG40PIYuNMhyYFmpCPH6SbVUnK4Gsl4mszU98J5nzv7sYsK5oJzrDr7
 NDTe8HewQ5VZR+3M9pjF19WJJyJUpCQGSxh7KbM6cEpS7hHhi5T6FhrGLv9DZ1eDRW77EputEZz
 6Bez90i3TDw3Xqu0TEw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX817V3rNERLjA
 pcQOPCOJ+U1Zd8D4Q0vpm+95ZBbZeYTWuXeI6ydiFJzz4qJTQcomGBW94VaBMCov+hCEwf56Sqa
 +I97A1peXRtKgUIy8IMv82pcJ2ADZ2E=
X-Proofpoint-ORIG-GUID: C3CW5DnDtB_03IO2EMm2pwtwT-c4umBL
X-Proofpoint-GUID: C3CW5DnDtB_03IO2EMm2pwtwT-c4umBL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054

On 11/12/26 5:36 AM, Varadarajan Narayanan wrote:
> Describe and enable the PWM block on IPQ5210.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> ---
> +	pwm_default_state: pwm-default-state {
> +		pins = "gpio11";
> +		function = "pwm0";
> +		drive-strength = <6>;
> +		bias-pull-down;
> +	};
This function definition can comfortably live in the SoC DTSI
and be assigned to the controller there


[...]
> +		pwm: pwm@1941010 {
> +			compatible = "qcom,ipq5210-pwm", "qcom,ipq6018-pwm";
> +			reg = <0x0 0x01941010 0x0 0x20>;
> +			clocks = <&gcc GCC_ADSS_PWM_CLK>;
> +			assigned-clocks = <&gcc GCC_ADSS_PWM_CLK>;
> +			assigned-clock-rates = <100000000>;
> +			#pwm-cells = <3>;
> +			status = "okay";

That's the default value. But because the pin has other, useful
mux states, we may want to disable the controller here, following
other IPQs

Konrad
