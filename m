Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135347;
	b=qOb6wRbPdSuspkeygloxnJ3mZEZv1/dC/THtEiDtuY2cJbtICVj2Ph0eAdmrPJKj8g4n
	 Fi20HE0loiBZzol5GgpXl1dMQUI+wXzZlMO/WehWwlvRVpBfe0IftfeuzItmKX10B3Pmx
	 TRZwTaoSBFkHXLIRgHUHQw+5V+r9n1zkeukRLfZ7FKNYLREbE1EjduDemYQXJNVZ+Ld5X
	 Ey0LFtxJGc8JaXSFr/z8izPRyQql0iwrdWL09mJZbSO8T+d/PANDskc8UDsJjqw6A6tkQ
	 Qaul9H82FCySRY3B5TV1DlFr1EmeTUSur7l7xLqk7sa0/AV59kbj9ZN0FeU8EgQrslQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135347;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QhLwyYqxowFBZ5mCyG6qrv5mL8VNFZWfa0/y+5cZRFk=;
	b=fo5rgOQM4IZSLCksTdk6NlkHNR55TNYEmXPKxHuCVfTyt5Hq6SaSJJ5IAiw4dlKjcy5U
	 TpoB/IA9nFAkd7hxWkxr7nfoiY/uRNAhfCFGKaZaoKL6kNkJtEF0N5zOZu7SNwL7Svgnp
	 xHcSpz4SeewGqYiDiG5e99/xssLV/qxbS7mQaC7bEY16MMmsYvDIRIS0LSp5CxajEo9G5
	 HIV29ZcVA/8UIk/YqQrPrjWXVgIEQuJjo8vudQA09WiuXfZQ20lhE25ovIF7wLCn16dBg
	 HS0cd1O3CmjVYXRhuOqj8J5kLEUZ62wuh3o8qyTrSgwA3UKW0nWFrvOv4F0z7F4IZKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SP8tCqC2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=awBOqOIf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8551A606A335
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 14:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8551A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SP8tCqC2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=awBOqOIf
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1QpY799879
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 14:29:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QhLwyYqxowFBZ5mCyG6qrv5mL8VNFZWfa0/y+5cZRFk=; b=SP8tCqC2J6TtRZCy
	K+dxlUNsOtBvLG2IGHUXX9HBwW5LWbF1EEq2o/ByvIX2XxH38Xo85fBWnR3ReBU5
	BuGBgU+sqmHlS2we8fOLY31WNCt2fDFkVbCho5xX737Lf05SN4mqqaOIW6l1lopx
	tq8O9/YzjdMdkYncl6QZXOqM9fbPtuGDoO7Wuv/vvNEv1zuKRxVs2xM+lK0P/wYT
	7FKpduFU7wiNAfAPgCruP5fcgg1rIQpHPbi6e8qvNKB5o9hSbmfxjbqGshFC3TfN
	vhXwAGBnxjDzTDZbaJvXE9DGi+IjUSAuUotq3kSx1vkhQ21xFg88ixvkA3B7vE7O
	nIt62Q==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth286e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 14:29:05 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so466430e0c.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 06:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796135345; x=1796740145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QhLwyYqxowFBZ5mCyG6qrv5mL8VNFZWfa0/y+5cZRFk=;
        b=awBOqOIfXhXF+UQjJIMbzusNwfuAUSB0clxJKniaya5NWWzOoZVqeXbN9YuQxpPBwn
         UuCPyfYHxxFunk+er4znQUFCWQ2j/puN4TKRLblRs9Iy/w01gLPRMrZ8wqHvgqbZDJa6
         dweCC4245KmmzXFw5U9JxVBeTeO+Z1pHZ8OX7TQ9nB2iq/+ZuoDOkkCILr/kvmMhtxJj
         43/dZ1tb+owMklPUxhr0lU0W+o3Ksodfeg9s3RH4JGVX/Dp5MlrBf68pZyNGyww8xMKu
         GciU7CExVHjYlBunUgScueEAPqH3R1rZeJfiCn7pXVQnviS25SDyJSF2EGylON57e8+J
         jd/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135345; x=1796740145;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QhLwyYqxowFBZ5mCyG6qrv5mL8VNFZWfa0/y+5cZRFk=;
        b=gFRVt+Qj3gEdgh3WHJYPRJl21nfeETa3WDdy0ag1y5x+ZhfhCqtaSSnkXg1ENNVmHh
         ObuqhGc9/iiO7LJ9ohK+elzvVzzaOGOXxBvSMgYaiNoOei+k8g+x7+z0cCtGdLrHaY+s
         SMkewhLqnTReIZrqG4CIjbW7POpxyD8Hv6GOjN4FMTiF8fBGGTsGydTdJUp7NujKBszD
         CZsGYYLY8uKdmEGEmlDAfuFdKE2/iSrI84FW4zRdPWVt/htPJWFFrvc8R0Q4CpXOD/9D
         42pxVhttplaDXWRJmpQ4bQb4WjOjoNw9viDN+uPyrNXCPfeMRM18noD1/YnUb3Ryr9MN
         jZkg==
X-Forwarded-Encrypted: i=1; AL+hErGsttMKIgqrMnG8Jdet7teVGawggD0MY6tCKkMrWghgr0VFGdiyLF3EPEl1bXpHsa9jG2VO9wfVAYvi@vger.kernel.org
X-Gm-Message-State: APuU4Z/gDZUg+FN5phzOjZOkJ+0HiihworfrndEsJk6YOONBkYtF+W+2
	Qvl4K2dvOZyHBWLeyaAVUoaKwiD6sJlvkSp0Um7O7rKpm9wtISQVNvQ1zc9bG7Zgru/HVFQf08a
	8gBUcK2uaw1VXFb/I3DkzwjovJ5vjIn3w8So0uRovxGwwxCyud8TzwH7f7hXT1aMS3fY2JEBk
X-Gm-Gg: AZFdTZeXeFiqYegkbaDOoSlD3njxH0cWBjfoSPy33YfufkJ9WyyiagqELZwnSeyG0EL
	WSVcvgcKlQ3rAoE4c4amAnV4LeuJqNjORo3/CYqS9CNy4JjfAwIji6oO26vWpGtB5wy+CZXtaBf
	gtbOU84N5f1iPcq14jnEGwc6hCdI/Eh5R7iOLjc1pD4a2T2KIeOvmh0lc8CQHtQYfIvm+kRE3d2
	EhJAiVXcZjtGEtBc3Wc6IBxZ+sb5xdliZYvrvxNRDMii+5EJ7rI72eMJAO8omUPQ81/3EQMUDVX
	AWk3qU6p79NTCMafIiHfI6lAmBb2oaoWSJZqBGoG6+Z9bMmv3JisfQHmWOVfBm4LVeFlaqY8gJi
	yA6yfNlZry2XXrQ88wR7YBj+sHDYgXJ7pDdNU4FTZlRTwqWFGMwy5W/SahXDXwJJkSQH6Sw==
X-Received: by 2002:a05:6122:6107:b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5ee8ae0f76bmr27607274e0c.2.1796135344599;
        Tue, 01 Dec 2026 06:29:04 -0800 (PST)
X-Received: by 2002:a05:6122:6107:b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5ee8ae0f76bmr27607240e0c.2.1796135344103;
        Tue, 01 Dec 2026 06:29:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1262054166b.11.2026.12.01.06.29.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:29:03 -0800 (PST)
Message-ID: <5e5ce92d-c33f-49fe-b6cc-47f789759bef@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:29:01 +0100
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
Subject: Re: [PATCH 6/6] arm64: dts: qcom: qrb2210-arduino-imola: add DP audio
 playback
To: Riccardo Mereu <r.mereu.kernel@arduino.cc>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Riccardo Mereu <r.mereu@arduino.cc>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
 <20261201131212.161224-7-r.mereu.kernel@arduino.cc>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201131212.161224-7-r.mereu.kernel@arduino.cc>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Ql3tlbScrLcX8j3iRbSkpHF3JGRYdv5m
X-Proofpoint-GUID: Ql3tlbScrLcX8j3iRbSkpHF3JGRYdv5m
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NyBTYWx0ZWRfX/PZw6aIfhqZo
 5wFPC2EYTFnVIsYSV59k3hIP13cZsaQTJxcA3217RrBy6m/4SVS7JMj0tco7Pk64yMymsMUVEcZ
 SFlzTFXezNN02KoUo5R3kkMyi1tvr2k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NyBTYWx0ZWRfXw5tPvtMAjdIL
 McL4B5L+uc/SRRrskOt+Zrjn1ie4T5t5+0hPr2u7MUz7/Z+ByjQZLBdoz4DCy3Qc1f1eju7HomG
 I9YQ7X+Sb+qwxlc6xfrlo2sI/BPEDVMvEpkwWg7oMPyulF3TsxPxS5oLHXn1fprV6qwqKwD9Axe
 923IYlRENQCBlVa0Iw9eHXxs0BIMSI1KOHAGJcw9phVeqrkEBEJsqaIW3goYAo0oqLZ2sh8/F6N
 MyPfTC6NM4FNRFQ1HPIOKoZJ3UMneon/nBRF555wRWGJB8glO3IobruHEh+uX0EHzWNO/eTqjP1
 7tVXtEBe8749xE5LIXTgpZtTJK+JxWfdIPYYGpmsHOE+90MUkVHtCrJhUcBzAhcYPn3O48lNspc
 WRIOVKWlPP3MgjpNGVaPL+oJrJeZD4gpsA3xQAZ51HUxb0jG5hdOu0xerprFcUaUe727xHQHpBs
 l96wRcFWjCFMNj0mzEg==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ed9b1 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=QRcJuNPln2B67cfwCdsA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010057

On 12/1/26 2:12 PM, Riccardo Mereu wrote:
> From: Riccardo Mereu <r.mereu@arduino.cc>
> 
> The UNO Q drives DisplayPort over its USB-C port through an ANX7625
> bridge. The bridge takes audio on an I2S input wired to the LPASS
> Secondary MI2S interface, data on SD0.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
