Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140396;
	b=ZmHXgkXMm/2aBJLLJ35TM/+kyAipiffNEcwH4OeoXc9e901JFg5wztIbgJn7a4ciu5Wn
	 EQ0Of0KmkqN8uu+nEnA6hFWUAPyMVsylDL0ZuyetlrvGkVM/KyhwRAeoHilqHMgP96U+f
	 F2XjnPccdwWWaWXD/0vLDcqVMbECm13JYJD4QJV0SpJlovTOSScS5pgkk3ehd3+I1CYuc
	 Ck0ei/oguRkV2wWv2Qj88GhDhVvcE9Y8SF0glSI1Ua9HerQGyU/CND5TbHsBRO/LeGJpr
	 q5bLwmfBjr3hTvv9183WTflUI+8s3a2hU1XH+5l2+oxjg5QjyF8dLLBkXfOCi/ywhqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140396;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=58upnlWs2CvEoIL3VMlZkNgeG0N+cOTnScxG4SIakjY=;
	b=IjSv1bdkoXOIEbzRSyQjTVtMQRsn7k961qZTO2PSkvRqeAlGa66O8Cegj7JrFmiD27Gq
	 RTbMvI+phMjGL4wfSKI4zC8kOtYDH5lr3KkP68cZzI+tgqAHVdOrSOwMv3WARu7Zp8SM+
	 Bx3yVJP9dcH0urz3GdmvJr8YWl6kUgdp3vzKt3b6QpGm/k7nZR5qV955J1SG9M2x7apOp
	 aC2lxNdzDsvb2pqIgCqt95Dti6nDwK7EFA2w773K3LmxQ+3ylzZoO+Ic6rPoNtMwut1UW
	 sH99KdCj1lN7c4e9fuelClvr8oDXeHzX5dnaR2+S+I4Is9bSliFRYD/ynfYqInc+TQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3FvuPSI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QUb7pggE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC07606A322
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EC07606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3FvuPSI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QUb7pggE
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6eUJ2347298
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:53:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	58upnlWs2CvEoIL3VMlZkNgeG0N+cOTnScxG4SIakjY=; b=L3FvuPSIYukST2+7
	zRjeMOEN2ujDZq6S1YR4+pzC+71TX+cG2ugElaEMlzli+kPBTWtD3DtBgMM/KVBE
	fLEX2KWOMmidBGwixnfj1q//J3BhljNZXym2K+gahgyHMnFpBS2EO2p86KjKXyEI
	M2MS5QNXzVWEPMLnrZ0oWX9YGYZiKZAGPxaH4+d/Jm58o8viwbcEvhGObc/2rV04
	hOmSQoo7q/I/2IU0aRDc+OAnOCybnw7KPH/RvYOwJ7c5+N6uqeiH9/hew1+66PWc
	4qhxKOlK58YmElaYkfJRe0/PohBkwsy64CbRJgVsraWM6oPHw0aD7JmdjX3V+fzp
	1DrkLw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadj7e3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:53:14 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e27bf2d30so43712241.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140393; x=1796745193; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58upnlWs2CvEoIL3VMlZkNgeG0N+cOTnScxG4SIakjY=;
        b=QUb7pggEENGJ2NtVb5cWykrfMvSSUlXcZr+EY3OZkW5KNX57+R8EY9+VY+xUo37Epc
         MiC4AS3RSsl/X+DnsmHcdV6nNqHMxpIh45ueELzgqZyn2kzagaVlGoRGQ66M3Z1yFKPv
         /XtM/gptbqWuvPMx+4ccMy/pxXU4xBDadxs5Lckff5sJbkWZuGCsvjNeAR0ml0u9CEmX
         jTJvXAsg1yz3cYuo5wqYo5O6WedUNNyGNSxRD9ObAsTTqqYDRfA0gFVz8WP5X+pQGBDn
         mDise0ArVJi0u/Hkv1/W0FC3FOV5blirVTAOeXV7+y9LRh6uJlzrP8mkxixR69gjgDCA
         E5jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140393; x=1796745193;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=58upnlWs2CvEoIL3VMlZkNgeG0N+cOTnScxG4SIakjY=;
        b=0zYeoggnL5kdiCn35EsTszZa3ay+ovFjhM6SzQEFSbeCr8FXZ+UWI8SJLGnqTQJdQ1
         XIorT63XvI6Oi9Rwtds5+XXyBI67SRzDqboGfF+C2qqE036nHjtoYe8+xReDTaokwx10
         /kkO9OSwJy9jvuiMxeDrKbSSaNT/ZeHR4WLTwUeovPMvIX23G79X8eaqrQR/dT/LWzt6
         0T34yVDkmMD8X3uzS64o5rPIaSFkkEdjWpPXaR5YkmHEt1S4l5Eu9s0OxZRzelEjUq/O
         qc3FJ7Cz5Wr8dcIx/HxGU1unswrFCLUlIYR2XP5puJ5MSYvFrNJor6UOcNDNM8qzHtX+
         MEOg==
X-Forwarded-Encrypted: i=1; AL+hErGHuHDl38MsTadfnPlITf2kzClpEVRsphJtHCWHR3oxFVPitiUuhas1Kjey5D2cQ4beEffpj5Ub1aLH@vger.kernel.org
X-Gm-Message-State: APuU4Z/c4/3VFvoVY4xwTRaVWCRBx098szzWbk0IWhV479HK+lvmFRt5
	WdI/tNyPFqq4C03taQO3vybaXgL47fuWkrFIW7cfZiaBEQgSVwffiDVmFpJkacWQERjpBnW/kF/
	IuQWk1jaicOVGGIIEWU7PVoWWLkfNYtyc+R29pG0Kj6FnIAa7sPbOv9bAYGGiRb/b
X-Gm-Gg: AZFdTZcruccvvOh64UzOnz2UD4liMkZ2mXsRy7ZVmjWZEzRMPxZSCL7mDXMv5bgBoMk
	NwxZ9LIuv9eXkU1OCLCVndexFL5DDu1FKSdh2c1HiXkqxrMgJm2JYi7XaSoPfnsaPcK4d37ex0h
	umxdOzONw+7bvT9j4LUI/XuKv9HEEleC6xXjf/D4RfmE7P9X+6XuYDIg+ZbBljIXOs44ZiZrK/b
	lt7/y05jnXnFbrrkRxNp6G/FBLRzYo63IQOTjlrKWlNgw/NZ8ByqdNR3efQZzxHniu4Hw/a+XjW
	kHPTl07Yoe5BCwpLeNk36pWylUtEyRr4NjhaOuCzlB2PpqNBg6JtKr0/D84nfdiBQGGs1fXCN9v
	qIll3FH1uGg/QLJDdWYObwL+2T+pEfvWf/3nwlSjC60V46nb3Nwup2znmr99raCYLD/1grQ==
X-Received: by 2002:a05:6122:650b:b0:5ec:abdc:bb72 with SMTP id 71dfb90a1353d-5ee8ae6b2a2mr27228722e0c.2.1796140393332;
        Tue, 01 Dec 2026 07:53:13 -0800 (PST)
X-Received: by 2002:a05:6122:650b:b0:5ec:abdc:bb72 with SMTP id 71dfb90a1353d-5ee8ae6b2a2mr27228682e0c.2.1796140392880;
        Tue, 01 Dec 2026 07:53:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm292047966b.26.2026.12.01.07.53.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:53:12 -0800 (PST)
Message-ID: <4d232225-9653-4864-bfda-f2ad846484c8@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:53:09 +0100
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
Subject: Re: [PATCH 1/7] dt-bindings: pinctrl: qcom,milos-tlmm: drop
 nonexistent gpio167 from pins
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
 <20261201-pinctrl-qcom-pins-pattern-fixes-v1-1-4cc1a5c7ef72@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-1-4cc1a5c7ef72@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: qaiIR-8wF7V2iun8oGjJou6qcqeVFYDo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX2B/CJrU2KRrr
 O1kYyswI39YPPeHqkXIRocJMd8dMKUuKAflMwnY9tftSF2sQoOUz18hz9TKZKFz/ocYT6FIfRkV
 qtlucI5HQWK7DwIfHX8OwnRA8Zw3KZmV8Wj/hBNVnQQN8Lg/BHSV7ChjPdETywXiQP8Hac3jKl8
 h5tN0IZiDNLBVMZ6MtgcOjADw+giTMGM8Bh268FGXYjnPdhwRr4dk/S2OCoHEtQxPIpr/bm4C/g
 x24WvHWiHllRKLWLAgl9PohKTR+1pzyfGHJYeD371114BCQ+tOfYP2wFX6JZTasiUIp87dImOuk
 gDcLEjogABtSYdiYrdtt/vLxa09Y7YrsQDLwMaAu1KAf1DwYwM9bWfpzTOyp4ydBdm92AoeKwf5
 AB3DhWrXVmzr/7Fcoh2orGeLUo6ctY8JD8LOQkTCIlJy0jNl5vmWEIZ6GDXSeYAryySICBWRHfX
 9Ipm++Fz8vYtAY+efGw==
X-Proofpoint-ORIG-GUID: qaiIR-8wF7V2iun8oGjJou6qcqeVFYDo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX6zCoP0gLGZNP
 sV91/qVGXpshL41/P9Upt0RS7VqdRfvOf5vkoAES2eQqfRfxwEtcFD+YHKOpnSFtm/FHHkgYY0y
 4+XH//hsUHF3VTRuozc6rjiNWNFJdkY=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0eed6a cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=2fITKrXlE13NVbvGS0gA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010063

On 12/1/26 4:47 PM, Bartosz Golaszewski wrote:
> The Milos TLMM has 167 GPIOs (0 to 166), pin 167 is UFS_RESET. The pins
> pattern wrongly accepts gpio167. Limit the pattern to gpio166.
> 
> Fixes: fd7dac34fda4 ("dt-bindings: pinctrl: document the Milos Top Level Mode Multiplexer")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
