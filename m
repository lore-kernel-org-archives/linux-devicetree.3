Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114324;
	b=WKGnXTXfrr5+cgoHxAu9N2tJ83ImEJTfnpB5trri5GDrYh7C5un/YIzG4qrK6+3ZpTMa
	 7q+JUlfA71Y46PbRmJQqXjzyClXQT+KSq+QLyzAQM3iwF9XGUfDwlIjkM3WaeTo3qbgdJ
	 zTCKKUpQiCz0D5Uq4dMnHx8rAEobNKsBvwHNfm/MjVMRob9EZBUwUIa5OAxAc9+q+rvM+
	 QqR1Ht8u+VZusdDfdG3ltc+x/Y7jxIK27yje6zpfjXX1reA5uRVfnlgqd1iPzeZFyjSFc
	 1LkEdRj6fNkkYXIXXiIx3bbCXrTZDaF8Yu+xrTrfqK/kzKVNlu0sTc00blz9m0whpoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114324;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=47hMYsNdadB2YI4XITQAuo8WZw1zBKmlryyD/fcWuHM=;
	b=QMcbc1Q9od8DojOshBOg7wRC3Ksg5M8eKG1uVn7d5jZrzYCYwuFSRMf1n2w6D+vRImdY
	 VHmiPqWVMVl6XAV9mmdsAOxGV3XkSm6RTJMcWqUz+BE1cko99qv7ExmKPYXbgh8Xd7ni5
	 bkzSrWA6moKZoK2C+ePHm8pfmu/jiZ4ppN9g6gKutNpcegQ0MVCxPsSN+EBYe4y6JcDI3
	 a9+oOQWm8NPGtzMh6VQvzPouDj628r3bF2NVcaQpzs2ne2PL2LTO2WGgIsPSe/Qkf3Ymz
	 3cLwmTx3R9C9w0lsPHGU9vqgwtcQflGIIM2gonF+ukwkMHjNBTP9G1CfqCCmTqtOM1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hGRGC3Ok;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CRfwrpJr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D98606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3D98606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hGRGC3Ok;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CRfwrpJr
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B157KvK3936041
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 08:38:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	47hMYsNdadB2YI4XITQAuo8WZw1zBKmlryyD/fcWuHM=; b=hGRGC3OkI6jaG5KT
	/jWIXuowvY5OkB4ifLmhODhLOw2S5c7Vpaos/bf+O496+qoMCjfuLclLxy80ajgg
	FshD4nF3WvVP4xXN4IRV2ymQIpSq0sw9nm7nGCXmtjWW4U+qKJzYDGa509hw7/sQ
	4M057Z5QoXf33UujhIr3JySU3SZifDgacWA1fN7SfxSg0UjhoxSRbew4wrJNHRQV
	bk3avdNOH7MH9LGqHzizYHGwuwD7Nk3pDeST8Q29apnkXGBroYR7SKdA0qGmR9HI
	41pRRgZ9f/2CLKZxMF/9nLzsQCRnyXgRaMUfK1y4DPrXv07bDjYn9PGxd2roSQ6u
	YOP/Pg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth0tm3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 08:38:42 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53630cded29so34829711cf.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796114322; x=1796719122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=47hMYsNdadB2YI4XITQAuo8WZw1zBKmlryyD/fcWuHM=;
        b=CRfwrpJrQrbPaymtBwUSYcGKAtYifkwwavq4P/61jApUP4tIxuNj0DOqiybsUrC0nB
         KxYwDsyBa1aRouyMBEGbsnAqBV+x0ClRombR/UJvBTKnkd98ONJPaEcac52fbkdewnAn
         AnlL9nW/kq/LODu48kKDgd682Q8xaAMEWFziauQhBqIYjfABYVVaVdHiOG1h6POcfHVm
         uQTNbWwqY7GDSUppTcf33fM/XVwk0ufwwsP+QQ2rCO9PDF17m368qYYzGIM7/unkQFlY
         fvk6MVfeEY5bbGgtVJJ+P9IjEyCHhny1mKw80I0wVTitClA2UTxyQm3h9OPX9xzCWvAG
         yUCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114322; x=1796719122;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=47hMYsNdadB2YI4XITQAuo8WZw1zBKmlryyD/fcWuHM=;
        b=mGs87UVO3sULGYa88Vp+WSKM88zT7PxUQY2nwWTUb+NBoEfFnZo58A4tE01AWhnkQl
         zyY7Kg1F+ajl/rj9WSV4wFrYsVjuK0Wye3YyK2JU0vq5dJMW0bSlrfvhV5n+3R8ZI+4Q
         GaPeWeGDWTWeqtkApYkdmZczBSgnW3z1bQjmEUrZ2WD039iQ5K4aS0EVOawPAcf3Dulq
         z6WHOun0BYdc4Gpvo3p30PB8tj9tdf5fzYDqUQ9+RwkwdKepJa3U5NaWBQzat+TMBjwX
         2XxwuPrSGJejE81tWWcbFXcqLNO/NJDDpakXld4A0wOSZ4+hLawL1gMm2+iIiiGhXjci
         JKmA==
X-Forwarded-Encrypted: i=1; AL+hErHKQc+eU2rW/J7DzLnFGz/ZTdIoNbcKOomeHzQK5QR1rtU0P1mVpV8KpcJx/XMX3V9skgUEybyIHC6A@vger.kernel.org
X-Gm-Message-State: APuU4Z+nA0s4qch2a/KoMdwJeKmyJ9OWShbas1uqtia4R/8jpYbfENlI
	0PAwY1ZvRiA3HB32S4ycliOddF9t1Uz0nfNycNxbySImoVgCPT5crHKymhJE4uot8e9w+Nf6R8b
	5oIQSYdwJAZIkDHeLTB4tji1CDhXXzcl55CV/a6lbRD6pBy2umGqgJzyd8V1kttE5
X-Gm-Gg: AZFdTZfgadqNcrD9FfCMb4ifQl6rEu67RJ44rM0Cmsj/lQ3knULGUfQJuNhHEPoSg0Z
	Jzrrx3dyOTDmGX0xMgpJSDBdTRkmcXC3e54H82K524ot8JBOV8+/J/q7qMfAbYrlvVgPbQmGV98
	+UUAgtpE7F2FXuyMpys2lN9OynqOCctdFJGI42M79nMf2jA3uWV3E0ybjl8PksiqK5+fO/yR6c+
	lV0UVs7ZALKXgL2h7RhdzubwZDwQOMe4fxic6lP81NoOkMA6G8R6kFdWhlb7S4Z6n5CoMDXLqEP
	S2395Y918h3HTvVUwBjGfQkk/DZNVk4rzFdGGBlLFBdusVFX4m7FgGQuk3XXM2tu22o8PZYjGGi
	KbxqvC3gIJJw0MC3bUxZriFlfY8rm+ibvnZDjyJ1KdIhx1WE9POoGnTUHJh2akgeidhLa6Q==
X-Received: by 2002:a05:6214:4a02:b0:921:38fb:3be7 with SMTP id 6a1803df08f44-92138fb3e07mr820896226d6.2.1796114322014;
        Tue, 01 Dec 2026 00:38:42 -0800 (PST)
X-Received: by 2002:a05:6214:4a02:b0:921:38fb:3be7 with SMTP id 6a1803df08f44-92138fb3e07mr820895746d6.2.1796114321445;
        Tue, 01 Dec 2026 00:38:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1231078366b.35.2026.12.01.00.38.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 00:38:38 -0800 (PST)
Message-ID: <02068948-17b4-4e1d-9ed5-fb29ac311604@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 09:38:37 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: qcs6490-rb3gen2: Fix GL3590 USB hub
 port numbers
To: Chen-Yu Tsai <wenst@chromium.org>, Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
        stable@vger.kernel.org
References: <20261130113021.611298-1-wenst@chromium.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130113021.611298-1-wenst@chromium.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: _ftEQjhOQLnEOhOo-aLrtrXHanC0J8tq
X-Proofpoint-GUID: _ftEQjhOQLnEOhOo-aLrtrXHanC0J8tq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX6/KG2jNg8lo7
 5ScCu06B9WSXy6qDzxaKLVuDWzGgWFt75KEYSOLxQihomHGYW2m7so7eBHPWGHArBezmvp4uHZr
 dw4Y2fnWn2EZ+l3LYOrRhFBOfFUNPzI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfXwgyb47/ghbe5
 saSyFRzHqZiqj/mvHOdTZAi01MnlWejbCWtx+Erppkuu2i93SbZAad5h2Fpm/RbGphKRWGGsims
 kgtUvJLOs1YyoAV4rbh07yhUA4bI7wMhshMhGmLA1043nnk676kW7p/SHbV7hlOpMywhU7NqPSo
 2/3yrgcFPlbLG9fq1EUWTfGq2olxeo94lii4gVwaZZ5RH2M5PQ/88bc+pes3wTwe/KuwDuB94WG
 j3SgFLuX33alHgKoGi6r2lhhy0huMwwBPS1qsr1FfLoFz2Qef06miHbIChRQoUQNKZLQCdrGzGA
 Tfi+P2zWp0KHkXFaEGr7TTswSTAcReqer0nA6ZEaqVTK/Vsiip7WsILEWqZnZpp2ayAZ7kieN4B
 dkE9Mjd8jKYsYIOovMI6Kr29DDL+j/lS/lNOq7kmJH0GXviDgeGpFPq3A+q80gFkLzIidbeKgV9
 aefAlYV4O2GqrYRloTA==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0e8793 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=DcLTWjWQx9K5Cgq2sV4A:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010034

On 11/30/26 12:30 PM, Chen-Yu Tsai wrote:
> Per the USB device DT binding (usb-device.yaml), the reg property of a
> child node under a USB host controller specifies the host-controller
> port number to which the device is attached. On an xHCI controller,
> ports are numbered 1..MaxPorts across both USB 3.0 and USB 2.0
> protocols.

Thanks!

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
